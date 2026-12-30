local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Library = {}
local Icons = {
    moon = "10734897102", sun = "10734974297", ["minimize-2"] = "10734895530",
    ["maximize-2"] = "10734886496", x = "10747384394", bot = "10709782230",
    settings = "10734950309", link = "10723426722", eye = "10723346959",
    rocket = "10734934585", coins = "10709811110", wallet = "10747376205",
    camera = "10709789686", terminal = "10734982144", shield = "10734951847",
    ["book-open"] = "10709781717", key = "10723416652", ["gamepad-2"] = "10723395215",
    gem = "10723396000", clock = "10709805144", ["bar-chart"] = "10709773755",
    ["chevron-down"] = "10709790948", ["chevron-right"] = "10709791437",
    ["chevron-left"] = "10709791281", play = "10734923549", pause = "10734919336",
    info = "10723415903", check = "10709790644", ["alert-circle"] = "10709752996",
    menu = "10734887784", keyboard = "10723416765", plus = "10734924532",
    minus = "10734896206", ["wand-2"] = "10747376349",
    ["layout-dashboard"] = "10723424646", ["sliders-horizontal"] = "10734963191",
    crown = "10709818626", ["sun-moon"] = "10734973999", square = "10734965702",
    swords = "10734975692", calendar = "10709789505", code = "10709810463"
}
local Palettes = {
    Dark = {
        Background = Color3.fromRGB(8, 14, 29), Surface = Color3.fromRGB(15, 25, 45),
        Hover = Color3.fromRGB(24, 40, 68), Stroke = Color3.fromRGB(39, 57, 91),
        Text = Color3.fromRGB(239, 245, 255), Sub = Color3.fromRGB(151, 168, 197),
        Accent = Color3.fromRGB(65, 155, 255), Off = Color3.fromRGB(51, 67, 95),
        Input = Color3.fromRGB(9, 19, 36)
    },
    Light = {
        Background = Color3.fromRGB(242, 246, 252), Surface = Color3.fromRGB(255, 255, 255),
        Hover = Color3.fromRGB(224, 236, 252), Stroke = Color3.fromRGB(191, 208, 233),
        Text = Color3.fromRGB(24, 40, 67), Sub = Color3.fromRGB(77, 100, 137),
        Accent = Color3.fromRGB(36, 112, 221), Off = Color3.fromRGB(174, 193, 216),
        Input = Color3.fromRGB(238, 244, 252)
    }
}
local function create(class, props, parent)
    local object = Instance.new(class)
    for key, value in pairs(props or {}) do
        if key ~= "Parent" then object[key] = value end
    end
    object.Parent = parent or (props and props.Parent)
    return object
end
local function round(object, pixels)
    create("UICorner", {CornerRadius = UDim.new(0, pixels or 10)}, object)
    return object
end
local function padding(object, x, y)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x),
        PaddingTop = UDim.new(0, y), PaddingBottom = UDim.new(0, y)
    }, object)
    return object
end
local function animate(object, duration, props)
    local ok, track = pcall(function()
        return TweenService:Create(object, TweenInfo.new(duration or .18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    end)
    if ok then track:Play() end
end
-- Lucide-style spritesheet coordinates from DuxiiT/auto-strat, Sources/Icons.lua.
-- Existing standalone icons retain priority for backward compatibility.
local SpriteSheets = {
    [1] = "rbxassetid://128927283736760",
    [10] = "rbxassetid://104497483720372",
    [11] = "rbxassetid://80140990251496",
    [12] = "rbxassetid://97131814650534",
    [13] = "rbxassetid://96078708260290",
    [14] = "rbxassetid://70903950566651",
    [15] = "rbxassetid://114026896479912",
    [16] = "rbxassetid://83367138989408",
    [2] = "rbxassetid://81353574172342",
    [3] = "rbxassetid://96693783610596",
    [4] = "rbxassetid://71810268943113",
    [5] = "rbxassetid://90615959421366",
    [6] = "rbxassetid://139368732685813",
    [7] = "rbxassetid://93333318277178",
    [8] = "rbxassetid://133344323912973",
    [9] = "rbxassetid://120008128000515",
    [17] = "rbxassetid://109457688092190",
}
local SpriteIcons = {
    ["a-arrow-down"] = {1, 0, 0},
    ["a-arrow-up"] = {1, 96, 0},
    ["a-large-small"] = {1, 192, 0},
    ["accessibility"] = {1, 288, 0},
    ["activity"] = {1, 384, 0},
    ["air-vent"] = {1, 480, 0},
    ["airplay"] = {1, 576, 0},
    ["alarm-clock-check"] = {1, 672, 0},
    ["alarm-clock-minus"] = {1, 768, 0},
    ["alarm-clock-off"] = {1, 864, 0},
    ["alarm-clock-plus"] = {1, 0, 96},
    ["alarm-clock"] = {1, 96, 96},
    ["alarm-smoke"] = {1, 192, 96},
    ["album"] = {1, 288, 96},
    ["align-center-horizontal"] = {1, 384, 96},
    ["align-center-vertical"] = {1, 480, 96},
    ["align-center"] = {1, 576, 96},
    ["align-end-horizontal"] = {1, 672, 96},
    ["align-end-vertical"] = {1, 768, 96},
    ["align-horizontal-distribute-center"] = {1, 864, 96},
    ["align-horizontal-distribute-end"] = {1, 0, 192},
    ["align-horizontal-distribute-start"] = {1, 96, 192},
    ["align-horizontal-justify-center"] = {1, 192, 192},
    ["align-horizontal-justify-end"] = {1, 288, 192},
    ["align-horizontal-justify-start"] = {1, 384, 192},
    ["align-horizontal-space-around"] = {1, 480, 192},
    ["align-horizontal-space-between"] = {1, 576, 192},
    ["align-justify"] = {1, 672, 192},
    ["align-left"] = {1, 768, 192},
    ["align-right"] = {1, 864, 192},
    ["align-start-horizontal"] = {1, 0, 288},
    ["align-start-vertical"] = {1, 96, 288},
    ["align-vertical-distribute-center"] = {1, 192, 288},
    ["align-vertical-distribute-end"] = {1, 288, 288},
    ["align-vertical-distribute-start"] = {1, 384, 288},
    ["align-vertical-justify-center"] = {1, 480, 288},
    ["align-vertical-justify-end"] = {1, 576, 288},
    ["align-vertical-justify-start"] = {1, 672, 288},
    ["align-vertical-space-around"] = {1, 768, 288},
    ["align-vertical-space-between"] = {1, 864, 288},
    ["ambulance"] = {1, 0, 384},
    ["ampersand"] = {1, 96, 384},
    ["ampersands"] = {1, 192, 384},
    ["amphora"] = {1, 288, 384},
    ["anchor"] = {1, 384, 384},
    ["angry"] = {1, 480, 384},
    ["annoyed"] = {1, 576, 384},
    ["antenna"] = {1, 672, 384},
    ["anvil"] = {1, 768, 384},
    ["aperture"] = {1, 864, 384},
    ["app-window-mac"] = {1, 0, 480},
    ["app-window"] = {1, 96, 480},
    ["apple"] = {1, 192, 480},
    ["archive-restore"] = {1, 288, 480},
    ["archive-x"] = {1, 384, 480},
    ["archive"] = {1, 480, 480},
    ["armchair"] = {1, 576, 480},
    ["arrow-big-down-dash"] = {1, 672, 480},
    ["arrow-big-down"] = {1, 768, 480},
    ["arrow-big-left-dash"] = {1, 864, 480},
    ["arrow-big-left"] = {1, 0, 576},
    ["arrow-big-right-dash"] = {1, 96, 576},
    ["arrow-big-right"] = {1, 192, 576},
    ["arrow-big-up-dash"] = {1, 288, 576},
    ["arrow-big-up"] = {1, 384, 576},
    ["arrow-down-0-1"] = {1, 480, 576},
    ["arrow-down-1-0"] = {1, 576, 576},
    ["arrow-down-a-z"] = {1, 672, 576},
    ["arrow-down-from-line"] = {1, 768, 576},
    ["arrow-down-left"] = {1, 864, 576},
    ["arrow-down-narrow-wide"] = {1, 0, 672},
    ["arrow-down-right"] = {1, 96, 672},
    ["arrow-down-to-dot"] = {1, 192, 672},
    ["arrow-down-to-line"] = {1, 288, 672},
    ["arrow-down-up"] = {1, 384, 672},
    ["arrow-down-wide-narrow"] = {1, 480, 672},
    ["arrow-down-z-a"] = {1, 576, 672},
    ["arrow-down"] = {1, 672, 672},
    ["arrow-left-from-line"] = {1, 768, 672},
    ["arrow-left-right"] = {1, 864, 672},
    ["arrow-left-to-line"] = {1, 0, 768},
    ["arrow-left"] = {1, 96, 768},
    ["arrow-right-from-line"] = {1, 192, 768},
    ["arrow-right-left"] = {1, 288, 768},
    ["arrow-right-to-line"] = {1, 384, 768},
    ["arrow-right"] = {1, 480, 768},
    ["arrow-up-0-1"] = {1, 576, 768},
    ["arrow-up-1-0"] = {1, 672, 768},
    ["arrow-up-a-z"] = {1, 768, 768},
    ["arrow-up-down"] = {1, 864, 768},
    ["arrow-up-from-dot"] = {1, 0, 864},
    ["arrow-up-from-line"] = {1, 96, 864},
    ["arrow-up-left"] = {1, 192, 864},
    ["arrow-up-narrow-wide"] = {1, 288, 864},
    ["arrow-up-right"] = {1, 384, 864},
    ["arrow-up-to-line"] = {1, 480, 864},
    ["arrow-up-wide-narrow"] = {1, 576, 864},
    ["arrow-up-z-a"] = {1, 672, 864},
    ["arrow-up"] = {1, 768, 864},
    ["arrows-up-from-line"] = {1, 864, 864},
    ["asterisk"] = {2, 0, 0},
    ["at-sign"] = {2, 96, 0},
    ["atom"] = {2, 192, 0},
    ["audio-lines"] = {2, 288, 0},
    ["audio-waveform"] = {2, 384, 0},
    ["award"] = {2, 480, 0},
    ["axe"] = {2, 576, 0},
    ["axis-3d"] = {2, 672, 0},
    ["baby"] = {2, 768, 0},
    ["backpack"] = {2, 864, 0},
    ["badge-alert"] = {2, 0, 96},
    ["badge-cent"] = {2, 96, 96},
    ["badge-check"] = {2, 192, 96},
    ["badge-dollar-sign"] = {2, 288, 96},
    ["badge-euro"] = {2, 384, 96},
    ["badge-help"] = {2, 480, 96},
    ["badge-indian-rupee"] = {2, 576, 96},
    ["badge-info"] = {2, 672, 96},
    ["badge-japanese-yen"] = {2, 768, 96},
    ["badge-minus"] = {2, 864, 96},
    ["badge-percent"] = {2, 0, 192},
    ["badge-plus"] = {2, 96, 192},
    ["badge-pound-sterling"] = {2, 192, 192},
    ["badge-russian-ruble"] = {2, 288, 192},
    ["badge-swiss-franc"] = {2, 384, 192},
    ["badge-x"] = {2, 480, 192},
    ["badge"] = {2, 576, 192},
    ["baggage-claim"] = {2, 672, 192},
    ["ban"] = {2, 768, 192},
    ["banana"] = {2, 864, 192},
    ["bandage"] = {2, 0, 288},
    ["banknote"] = {2, 96, 288},
    ["barcode"] = {2, 192, 288},
    ["baseline"] = {2, 288, 288},
    ["bath"] = {2, 384, 288},
    ["battery-charging"] = {2, 480, 288},
    ["battery-full"] = {2, 576, 288},
    ["battery-low"] = {2, 672, 288},
    ["battery-medium"] = {2, 768, 288},
    ["battery-warning"] = {2, 864, 288},
    ["battery"] = {2, 0, 384},
    ["beaker"] = {2, 96, 384},
    ["bean-off"] = {2, 192, 384},
    ["bean"] = {2, 288, 384},
    ["bed-double"] = {2, 384, 384},
    ["bed-single"] = {2, 480, 384},
    ["bed"] = {2, 576, 384},
    ["beef"] = {2, 672, 384},
    ["beer-off"] = {2, 768, 384},
    ["beer"] = {2, 864, 384},
    ["bell-dot"] = {2, 0, 480},
    ["bell-electric"] = {2, 96, 480},
    ["bell-minus"] = {2, 192, 480},
    ["bell-off"] = {2, 288, 480},
    ["bell-plus"] = {2, 384, 480},
    ["bell-ring"] = {2, 480, 480},
    ["bell"] = {2, 576, 480},
    ["between-horizontal-end"] = {2, 672, 480},
    ["between-horizontal-start"] = {2, 768, 480},
    ["between-vertical-end"] = {2, 864, 480},
    ["between-vertical-start"] = {2, 0, 576},
    ["biceps-flexed"] = {2, 96, 576},
    ["bike"] = {2, 192, 576},
    ["binary"] = {2, 288, 576},
    ["binoculars"] = {2, 384, 576},
    ["biohazard"] = {2, 480, 576},
    ["bird"] = {2, 576, 576},
    ["bitcoin"] = {2, 672, 576},
    ["blend"] = {2, 768, 576},
    ["blinds"] = {2, 864, 576},
    ["blocks"] = {2, 0, 672},
    ["bluetooth-connected"] = {2, 96, 672},
    ["bluetooth-off"] = {2, 192, 672},
    ["bluetooth-searching"] = {2, 288, 672},
    ["bluetooth"] = {2, 384, 672},
    ["bold"] = {2, 480, 672},
    ["bolt"] = {2, 576, 672},
    ["bomb"] = {2, 672, 672},
    ["bone"] = {2, 768, 672},
    ["book-a"] = {2, 864, 672},
    ["book-audio"] = {2, 0, 768},
    ["book-check"] = {2, 96, 768},
    ["book-copy"] = {2, 192, 768},
    ["book-dashed"] = {2, 288, 768},
    ["book-down"] = {2, 384, 768},
    ["book-headphones"] = {2, 480, 768},
    ["book-heart"] = {2, 576, 768},
    ["book-image"] = {2, 672, 768},
    ["book-key"] = {2, 768, 768},
    ["book-lock"] = {2, 864, 768},
    ["book-marked"] = {2, 0, 864},
    ["book-minus"] = {2, 96, 864},
    ["book-open-check"] = {2, 192, 864},
    ["book-open-text"] = {2, 288, 864},
    ["book-open"] = {2, 384, 864},
    ["book-plus"] = {2, 480, 864},
    ["book-text"] = {2, 576, 864},
    ["book-type"] = {2, 672, 864},
    ["book-up-2"] = {2, 768, 864},
    ["book-up"] = {2, 864, 864},
    ["book-user"] = {3, 0, 0},
    ["book-x"] = {3, 96, 0},
    ["book"] = {3, 192, 0},
    ["bookmark-check"] = {3, 288, 0},
    ["bookmark-minus"] = {3, 384, 0},
    ["bookmark-plus"] = {3, 480, 0},
    ["bookmark-x"] = {3, 576, 0},
    ["bookmark"] = {3, 672, 0},
    ["boom-box"] = {3, 768, 0},
    ["bot-message-square"] = {3, 864, 0},
    ["bot-off"] = {3, 0, 96},
    ["bot"] = {3, 96, 96},
    ["box"] = {3, 192, 96},
    ["boxes"] = {3, 288, 96},
    ["braces"] = {3, 384, 96},
    ["brackets"] = {3, 480, 96},
    ["brain-circuit"] = {3, 576, 96},
    ["brain-cog"] = {3, 672, 96},
    ["brain"] = {3, 768, 96},
    ["brick-wall"] = {3, 864, 96},
    ["briefcase-business"] = {3, 0, 192},
    ["briefcase-conveyor-belt"] = {3, 96, 192},
    ["briefcase-medical"] = {3, 192, 192},
    ["briefcase"] = {3, 288, 192},
    ["bring-to-front"] = {3, 384, 192},
    ["brush"] = {3, 480, 192},
    ["bug-off"] = {3, 576, 192},
    ["bug-play"] = {3, 672, 192},
    ["bug"] = {3, 768, 192},
    ["building-2"] = {3, 864, 192},
    ["building"] = {3, 0, 288},
    ["bus-front"] = {3, 96, 288},
    ["bus"] = {3, 192, 288},
    ["cable-car"] = {3, 288, 288},
    ["cable"] = {3, 384, 288},
    ["cake-slice"] = {3, 480, 288},
    ["cake"] = {3, 576, 288},
    ["calculator"] = {3, 672, 288},
    ["calendar-1"] = {3, 768, 288},
    ["calendar-arrow-down"] = {3, 864, 288},
    ["calendar-arrow-up"] = {3, 0, 384},
    ["calendar-check-2"] = {3, 96, 384},
    ["calendar-check"] = {3, 192, 384},
    ["calendar-clock"] = {3, 288, 384},
    ["calendar-cog"] = {3, 384, 384},
    ["calendar-days"] = {3, 480, 384},
    ["calendar-fold"] = {3, 576, 384},
    ["calendar-heart"] = {3, 672, 384},
    ["calendar-minus-2"] = {3, 768, 384},
    ["calendar-minus"] = {3, 864, 384},
    ["calendar-off"] = {3, 0, 480},
    ["calendar-plus-2"] = {3, 96, 480},
    ["calendar-plus"] = {3, 192, 480},
    ["calendar-range"] = {3, 288, 480},
    ["calendar-search"] = {3, 384, 480},
    ["calendar-sync"] = {3, 480, 480},
    ["calendar-x-2"] = {3, 576, 480},
    ["calendar-x"] = {3, 672, 480},
    ["calendar"] = {3, 768, 480},
    ["camera-off"] = {3, 864, 480},
    ["camera"] = {3, 0, 576},
    ["candy-cane"] = {3, 96, 576},
    ["candy-off"] = {3, 192, 576},
    ["candy"] = {3, 288, 576},
    ["cannabis"] = {3, 384, 576},
    ["captions-off"] = {3, 480, 576},
    ["captions"] = {3, 576, 576},
    ["car-front"] = {3, 672, 576},
    ["car-taxi-front"] = {3, 768, 576},
    ["car"] = {3, 864, 576},
    ["caravan"] = {3, 0, 672},
    ["carrot"] = {3, 96, 672},
    ["case-lower"] = {3, 192, 672},
    ["case-sensitive"] = {3, 288, 672},
    ["case-upper"] = {3, 384, 672},
    ["cassette-tape"] = {3, 480, 672},
    ["cast"] = {3, 576, 672},
    ["castle"] = {3, 672, 672},
    ["cat"] = {3, 768, 672},
    ["cctv"] = {3, 864, 672},
    ["chart-area"] = {3, 0, 768},
    ["chart-bar-big"] = {3, 96, 768},
    ["chart-bar-decreasing"] = {3, 192, 768},
    ["chart-bar-increasing"] = {3, 288, 768},
    ["chart-bar-stacked"] = {3, 384, 768},
    ["chart-bar"] = {3, 480, 768},
    ["chart-candlestick"] = {3, 576, 768},
    ["chart-column-big"] = {3, 672, 768},
    ["chart-column-decreasing"] = {3, 768, 768},
    ["chart-column-increasing"] = {3, 864, 768},
    ["chart-column-stacked"] = {3, 0, 864},
    ["chart-column"] = {3, 96, 864},
    ["chart-gantt"] = {3, 192, 864},
    ["chart-line"] = {3, 288, 864},
    ["chart-network"] = {3, 384, 864},
    ["chart-no-axes-column-decreasing"] = {3, 480, 864},
    ["chart-no-axes-column-increasing"] = {3, 576, 864},
    ["chart-no-axes-column"] = {3, 672, 864},
    ["chart-no-axes-combined"] = {3, 768, 864},
    ["chart-no-axes-gantt"] = {3, 864, 864},
    ["chart-pie"] = {4, 0, 0},
    ["chart-scatter"] = {4, 96, 0},
    ["chart-spline"] = {4, 192, 0},
    ["check-check"] = {4, 288, 0},
    ["check"] = {4, 384, 0},
    ["chef-hat"] = {4, 480, 0},
    ["cherry"] = {4, 576, 0},
    ["chevron-down"] = {4, 672, 0},
    ["chevron-first"] = {4, 768, 0},
    ["chevron-last"] = {4, 864, 0},
    ["chevron-left"] = {4, 0, 96},
    ["chevron-right"] = {4, 96, 96},
    ["chevron-up"] = {4, 192, 96},
    ["chevrons-down-up"] = {4, 288, 96},
    ["chevrons-down"] = {4, 384, 96},
    ["chevrons-left-right-ellipsis"] = {4, 480, 96},
    ["chevrons-left-right"] = {4, 576, 96},
    ["chevrons-left"] = {4, 672, 96},
    ["chevrons-right-left"] = {4, 768, 96},
    ["chevrons-right"] = {4, 864, 96},
    ["chevrons-up-down"] = {4, 0, 192},
    ["chevrons-up"] = {4, 96, 192},
    ["chrome"] = {4, 192, 192},
    ["church"] = {4, 288, 192},
    ["cigarette-off"] = {4, 384, 192},
    ["cigarette"] = {4, 480, 192},
    ["circle-alert"] = {4, 576, 192},
    ["circle-arrow-down"] = {4, 672, 192},
    ["circle-arrow-left"] = {4, 768, 192},
    ["circle-arrow-out-down-left"] = {4, 864, 192},
    ["circle-arrow-out-down-right"] = {4, 0, 288},
    ["circle-arrow-out-up-left"] = {4, 96, 288},
    ["circle-arrow-out-up-right"] = {4, 192, 288},
    ["circle-arrow-right"] = {4, 288, 288},
    ["circle-arrow-up"] = {4, 384, 288},
    ["circle-check-big"] = {4, 480, 288},
    ["circle-check"] = {4, 576, 288},
    ["circle-chevron-down"] = {4, 672, 288},
    ["circle-chevron-left"] = {4, 768, 288},
    ["circle-chevron-right"] = {4, 864, 288},
    ["circle-chevron-up"] = {4, 0, 384},
    ["circle-dashed"] = {4, 96, 384},
    ["circle-divide"] = {4, 192, 384},
    ["circle-dollar-sign"] = {4, 288, 384},
    ["circle-dot-dashed"] = {4, 384, 384},
    ["circle-dot"] = {4, 480, 384},
    ["circle-ellipsis"] = {4, 576, 384},
    ["circle-equal"] = {4, 672, 384},
    ["circle-fading-arrow-up"] = {4, 768, 384},
    ["circle-fading-plus"] = {4, 864, 384},
    ["circle-gauge"] = {4, 0, 480},
    ["circle-help"] = {4, 96, 480},
    ["circle-minus"] = {4, 192, 480},
    ["circle-off"] = {4, 288, 480},
    ["circle-parking-off"] = {4, 384, 480},
    ["circle-parking"] = {4, 480, 480},
    ["circle-pause"] = {4, 576, 480},
    ["circle-percent"] = {4, 672, 480},
    ["circle-play"] = {4, 768, 480},
    ["circle-plus"] = {4, 864, 480},
    ["circle-power"] = {4, 0, 576},
    ["circle-slash-2"] = {4, 96, 576},
    ["circle-slash"] = {4, 192, 576},
    ["circle-stop"] = {4, 288, 576},
    ["circle-user-round"] = {4, 384, 576},
    ["circle-user"] = {4, 480, 576},
    ["circle-x"] = {4, 576, 576},
    ["circle"] = {4, 672, 576},
    ["circuit-board"] = {4, 768, 576},
    ["citrus"] = {4, 864, 576},
    ["clapperboard"] = {4, 0, 672},
    ["clipboard-check"] = {4, 96, 672},
    ["clipboard-copy"] = {4, 192, 672},
    ["clipboard-list"] = {4, 288, 672},
    ["clipboard-minus"] = {4, 384, 672},
    ["clipboard-paste"] = {4, 480, 672},
    ["clipboard-pen-line"] = {4, 576, 672},
    ["clipboard-pen"] = {4, 672, 672},
    ["clipboard-plus"] = {4, 768, 672},
    ["clipboard-type"] = {4, 864, 672},
    ["clipboard-x"] = {4, 0, 768},
    ["clipboard"] = {4, 96, 768},
    ["clock-1"] = {4, 192, 768},
    ["clock-10"] = {4, 288, 768},
    ["clock-11"] = {4, 384, 768},
    ["clock-12"] = {4, 480, 768},
    ["clock-2"] = {4, 576, 768},
    ["clock-3"] = {4, 672, 768},
    ["clock-4"] = {4, 768, 768},
    ["clock-5"] = {4, 864, 768},
    ["clock-6"] = {4, 0, 864},
    ["clock-7"] = {4, 96, 864},
    ["clock-8"] = {4, 192, 864},
    ["clock-9"] = {4, 288, 864},
    ["clock-alert"] = {4, 384, 864},
    ["clock-arrow-down"] = {4, 480, 864},
    ["clock-arrow-up"] = {4, 576, 864},
    ["clock"] = {4, 672, 864},
    ["cloud-alert"] = {4, 768, 864},
    ["cloud-cog"] = {4, 864, 864},
    ["cloud-download"] = {5, 0, 0},
    ["cloud-drizzle"] = {5, 96, 0},
    ["cloud-fog"] = {5, 192, 0},
    ["cloud-hail"] = {5, 288, 0},
    ["cloud-lightning"] = {5, 384, 0},
    ["cloud-moon-rain"] = {5, 480, 0},
    ["cloud-moon"] = {5, 576, 0},
    ["cloud-off"] = {5, 672, 0},
    ["cloud-rain-wind"] = {5, 768, 0},
    ["cloud-rain"] = {5, 864, 0},
    ["cloud-snow"] = {5, 0, 96},
    ["cloud-sun-rain"] = {5, 96, 96},
    ["cloud-sun"] = {5, 192, 96},
    ["cloud-upload"] = {5, 288, 96},
    ["cloud"] = {5, 384, 96},
    ["cloudy"] = {5, 480, 96},
    ["clover"] = {5, 576, 96},
    ["club"] = {5, 672, 96},
    ["code-xml"] = {5, 768, 96},
    ["code"] = {5, 864, 96},
    ["codepen"] = {5, 0, 192},
    ["codesandbox"] = {5, 96, 192},
    ["coffee"] = {5, 192, 192},
    ["cog"] = {5, 288, 192},
    ["coins"] = {5, 384, 192},
    ["columns-2"] = {5, 480, 192},
    ["columns-3"] = {5, 576, 192},
    ["columns-4"] = {5, 672, 192},
    ["combine"] = {5, 768, 192},
    ["command"] = {5, 864, 192},
    ["compass"] = {5, 0, 288},
    ["component"] = {5, 96, 288},
    ["computer"] = {5, 192, 288},
    ["concierge-bell"] = {5, 288, 288},
    ["cone"] = {5, 384, 288},
    ["construction"] = {5, 480, 288},
    ["contact-round"] = {5, 576, 288},
    ["contact"] = {5, 672, 288},
    ["container"] = {5, 768, 288},
    ["contrast"] = {5, 864, 288},
    ["cookie"] = {5, 0, 384},
    ["cooking-pot"] = {5, 96, 384},
    ["copy-check"] = {5, 192, 384},
    ["copy-minus"] = {5, 288, 384},
    ["copy-plus"] = {5, 384, 384},
    ["copy-slash"] = {5, 480, 384},
    ["copy-x"] = {5, 576, 384},
    ["copy"] = {5, 672, 384},
    ["copyleft"] = {5, 768, 384},
    ["copyright"] = {5, 864, 384},
    ["corner-down-left"] = {5, 0, 480},
    ["corner-down-right"] = {5, 96, 480},
    ["corner-left-down"] = {5, 192, 480},
    ["corner-left-up"] = {5, 288, 480},
    ["corner-right-down"] = {5, 384, 480},
    ["corner-right-up"] = {5, 480, 480},
    ["corner-up-left"] = {5, 576, 480},
    ["corner-up-right"] = {5, 672, 480},
    ["cpu"] = {5, 768, 480},
    ["creative-commons"] = {5, 864, 480},
    ["credit-card"] = {5, 0, 576},
    ["croissant"] = {5, 96, 576},
    ["crop"] = {5, 192, 576},
    ["cross"] = {5, 288, 576},
    ["crosshair"] = {5, 384, 576},
    ["crown"] = {5, 480, 576},
    ["cuboid"] = {5, 576, 576},
    ["cup-soda"] = {5, 672, 576},
    ["currency"] = {5, 768, 576},
    ["cylinder"] = {5, 864, 576},
    ["dam"] = {5, 0, 672},
    ["database-backup"] = {5, 96, 672},
    ["database-zap"] = {5, 192, 672},
    ["database"] = {5, 288, 672},
    ["delete"] = {5, 384, 672},
    ["dessert"] = {5, 480, 672},
    ["diameter"] = {5, 576, 672},
    ["diamond-minus"] = {5, 672, 672},
    ["diamond-percent"] = {5, 768, 672},
    ["diamond-plus"] = {5, 864, 672},
    ["diamond"] = {5, 0, 768},
    ["dice-1"] = {5, 96, 768},
    ["dice-2"] = {5, 192, 768},
    ["dice-3"] = {5, 288, 768},
    ["dice-4"] = {5, 384, 768},
    ["dice-5"] = {5, 480, 768},
    ["dice-6"] = {5, 576, 768},
    ["dices"] = {5, 672, 768},
    ["diff"] = {5, 768, 768},
    ["disc-2"] = {5, 864, 768},
    ["disc-3"] = {5, 0, 864},
    ["disc-album"] = {5, 96, 864},
    ["disc"] = {5, 192, 864},
    ["divide"] = {5, 288, 864},
    ["dna-off"] = {5, 384, 864},
    ["dna"] = {5, 480, 864},
    ["dock"] = {5, 576, 864},
    ["dog"] = {5, 672, 864},
    ["dollar-sign"] = {5, 768, 864},
    ["donut"] = {5, 864, 864},
    ["door-closed"] = {6, 0, 0},
    ["door-open"] = {6, 96, 0},
    ["dot"] = {6, 192, 0},
    ["download"] = {6, 288, 0},
    ["drafting-compass"] = {6, 384, 0},
    ["drama"] = {6, 480, 0},
    ["dribbble"] = {6, 576, 0},
    ["drill"] = {6, 672, 0},
    ["droplet-off"] = {6, 768, 0},
    ["droplet"] = {6, 864, 0},
    ["droplets"] = {6, 0, 96},
    ["drum"] = {6, 96, 96},
    ["drumstick"] = {6, 192, 96},
    ["dumbbell"] = {6, 288, 96},
    ["ear-off"] = {6, 384, 96},
    ["ear"] = {6, 480, 96},
    ["earth-lock"] = {6, 576, 96},
    ["earth"] = {6, 672, 96},
    ["eclipse"] = {6, 768, 96},
    ["egg-fried"] = {6, 864, 96},
    ["egg-off"] = {6, 0, 192},
    ["egg"] = {6, 96, 192},
    ["ellipsis-vertical"] = {6, 192, 192},
    ["ellipsis"] = {6, 288, 192},
    ["equal-approximately"] = {6, 384, 192},
    ["equal-not"] = {6, 480, 192},
    ["equal"] = {6, 576, 192},
    ["eraser"] = {6, 672, 192},
    ["ethernet-port"] = {6, 768, 192},
    ["euro"] = {6, 864, 192},
    ["expand"] = {6, 0, 288},
    ["external-link"] = {6, 96, 288},
    ["eye-closed"] = {6, 192, 288},
    ["eye-off"] = {6, 288, 288},
    ["eye"] = {6, 384, 288},
    ["facebook"] = {6, 480, 288},
    ["factory"] = {6, 576, 288},
    ["fan"] = {6, 672, 288},
    ["fast-forward"] = {6, 768, 288},
    ["feather"] = {6, 864, 288},
    ["fence"] = {6, 0, 384},
    ["ferris-wheel"] = {6, 96, 384},
    ["figma"] = {6, 192, 384},
    ["file-archive"] = {6, 288, 384},
    ["file-audio-2"] = {6, 384, 384},
    ["file-audio"] = {6, 480, 384},
    ["file-axis-3d"] = {6, 576, 384},
    ["file-badge-2"] = {6, 672, 384},
    ["file-badge"] = {6, 768, 384},
    ["file-box"] = {6, 864, 384},
    ["file-chart-column-increasing"] = {6, 0, 480},
    ["file-chart-column"] = {6, 96, 480},
    ["file-chart-line"] = {6, 192, 480},
    ["file-chart-pie"] = {6, 288, 480},
    ["file-check-2"] = {6, 384, 480},
    ["file-check"] = {6, 480, 480},
    ["file-clock"] = {6, 576, 480},
    ["file-code-2"] = {6, 672, 480},
    ["file-code"] = {6, 768, 480},
    ["file-cog"] = {6, 864, 480},
    ["file-diff"] = {6, 0, 576},
    ["file-digit"] = {6, 96, 576},
    ["file-down"] = {6, 192, 576},
    ["file-heart"] = {6, 288, 576},
    ["file-image"] = {6, 384, 576},
    ["file-input"] = {6, 480, 576},
    ["file-json-2"] = {6, 576, 576},
    ["file-json"] = {6, 672, 576},
    ["file-key-2"] = {6, 768, 576},
    ["file-key"] = {6, 864, 576},
    ["file-lock-2"] = {6, 0, 672},
    ["file-lock"] = {6, 96, 672},
    ["file-minus-2"] = {6, 192, 672},
    ["file-minus"] = {6, 288, 672},
    ["file-music"] = {6, 384, 672},
    ["file-output"] = {6, 480, 672},
    ["file-pen-line"] = {6, 576, 672},
    ["file-pen"] = {6, 672, 672},
    ["file-plus-2"] = {6, 768, 672},
    ["file-plus"] = {6, 864, 672},
    ["file-question"] = {6, 0, 768},
    ["file-scan"] = {6, 96, 768},
    ["file-search-2"] = {6, 192, 768},
    ["file-search"] = {6, 288, 768},
    ["file-sliders"] = {6, 384, 768},
    ["file-spreadsheet"] = {6, 480, 768},
    ["file-stack"] = {6, 576, 768},
    ["file-symlink"] = {6, 672, 768},
    ["file-terminal"] = {6, 768, 768},
    ["file-text"] = {6, 864, 768},
    ["file-type-2"] = {6, 0, 864},
    ["file-type"] = {6, 96, 864},
    ["file-up"] = {6, 192, 864},
    ["file-user"] = {6, 288, 864},
    ["file-video-2"] = {6, 384, 864},
    ["file-video"] = {6, 480, 864},
    ["file-volume-2"] = {6, 576, 864},
    ["file-volume"] = {6, 672, 864},
    ["file-warning"] = {6, 768, 864},
    ["file-x-2"] = {6, 864, 864},
    ["file-x"] = {7, 0, 0},
    ["file"] = {7, 96, 0},
    ["files"] = {7, 192, 0},
    ["film"] = {7, 288, 0},
    ["filter-x"] = {7, 384, 0},
    ["filter"] = {7, 480, 0},
    ["fingerprint"] = {7, 576, 0},
    ["fire-extinguisher"] = {7, 672, 0},
    ["fish-off"] = {7, 768, 0},
    ["fish-symbol"] = {7, 864, 0},
    ["fish"] = {7, 0, 96},
    ["flag-off"] = {7, 96, 96},
    ["flag-triangle-left"] = {7, 192, 96},
    ["flag-triangle-right"] = {7, 288, 96},
    ["flag"] = {7, 384, 96},
    ["flame-kindling"] = {7, 480, 96},
    ["flame"] = {7, 576, 96},
    ["flashlight-off"] = {7, 672, 96},
    ["flashlight"] = {7, 768, 96},
    ["flask-conical-off"] = {7, 864, 96},
    ["flask-conical"] = {7, 0, 192},
    ["flask-round"] = {7, 96, 192},
    ["flip-horizontal-2"] = {7, 192, 192},
    ["flip-horizontal"] = {7, 288, 192},
    ["flip-vertical-2"] = {7, 384, 192},
    ["flip-vertical"] = {7, 480, 192},
    ["flower-2"] = {7, 576, 192},
    ["flower"] = {7, 672, 192},
    ["focus"] = {7, 768, 192},
    ["fold-horizontal"] = {7, 864, 192},
    ["fold-vertical"] = {7, 0, 288},
    ["folder-archive"] = {7, 96, 288},
    ["folder-check"] = {7, 192, 288},
    ["folder-clock"] = {7, 288, 288},
    ["folder-closed"] = {7, 384, 288},
    ["folder-code"] = {7, 480, 288},
    ["folder-cog"] = {7, 576, 288},
    ["folder-dot"] = {7, 672, 288},
    ["folder-down"] = {7, 768, 288},
    ["folder-git-2"] = {7, 864, 288},
    ["folder-git"] = {7, 0, 384},
    ["folder-heart"] = {7, 96, 384},
    ["folder-input"] = {7, 192, 384},
    ["folder-kanban"] = {7, 288, 384},
    ["folder-key"] = {7, 384, 384},
    ["folder-lock"] = {7, 480, 384},
    ["folder-minus"] = {7, 576, 384},
    ["folder-open-dot"] = {7, 672, 384},
    ["folder-open"] = {7, 768, 384},
    ["folder-output"] = {7, 864, 384},
    ["folder-pen"] = {7, 0, 480},
    ["folder-plus"] = {7, 96, 480},
    ["folder-root"] = {7, 192, 480},
    ["folder-search-2"] = {7, 288, 480},
    ["folder-search"] = {7, 384, 480},
    ["folder-symlink"] = {7, 480, 480},
    ["folder-sync"] = {7, 576, 480},
    ["folder-tree"] = {7, 672, 480},
    ["folder-up"] = {7, 768, 480},
    ["folder-x"] = {7, 864, 480},
    ["folder"] = {7, 0, 576},
    ["folders"] = {7, 96, 576},
    ["footprints"] = {7, 192, 576},
    ["forklift"] = {7, 288, 576},
    ["forward"] = {7, 384, 576},
    ["frame"] = {7, 480, 576},
    ["framer"] = {7, 576, 576},
    ["frown"] = {7, 672, 576},
    ["fuel"] = {7, 768, 576},
    ["fullscreen"] = {7, 864, 576},
    ["gallery-horizontal-end"] = {7, 0, 672},
    ["gallery-horizontal"] = {7, 96, 672},
    ["gallery-thumbnails"] = {7, 192, 672},
    ["gallery-vertical-end"] = {7, 288, 672},
    ["gallery-vertical"] = {7, 384, 672},
    ["gamepad-2"] = {7, 480, 672},
    ["gamepad"] = {7, 576, 672},
    ["gauge"] = {7, 672, 672},
    ["gavel"] = {7, 768, 672},
    ["gem"] = {7, 864, 672},
    ["ghost"] = {7, 0, 768},
    ["gift"] = {7, 96, 768},
    ["git-branch-plus"] = {7, 192, 768},
    ["git-branch"] = {7, 288, 768},
    ["git-commit-horizontal"] = {7, 384, 768},
    ["git-commit-vertical"] = {7, 480, 768},
    ["git-compare-arrows"] = {7, 576, 768},
    ["git-compare"] = {7, 672, 768},
    ["git-fork"] = {7, 768, 768},
    ["git-graph"] = {7, 864, 768},
    ["git-merge"] = {7, 0, 864},
    ["git-pull-request-arrow"] = {7, 96, 864},
    ["git-pull-request-closed"] = {7, 192, 864},
    ["git-pull-request-create-arrow"] = {7, 288, 864},
    ["git-pull-request-create"] = {7, 384, 864},
    ["git-pull-request-draft"] = {7, 480, 864},
    ["git-pull-request"] = {7, 576, 864},
    ["github"] = {7, 672, 864},
    ["gitlab"] = {7, 768, 864},
    ["glass-water"] = {7, 864, 864},
    ["glasses"] = {8, 0, 0},
    ["globe-lock"] = {8, 96, 0},
    ["globe"] = {8, 192, 0},
    ["goal"] = {8, 288, 0},
    ["grab"] = {8, 384, 0},
    ["graduation-cap"] = {8, 480, 0},
    ["grape"] = {8, 576, 0},
    ["grid-2x2-check"] = {8, 672, 0},
    ["grid-2x2-plus"] = {8, 768, 0},
    ["grid-2x2-x"] = {8, 864, 0},
    ["grid-2x2"] = {8, 0, 96},
    ["grid-3x3"] = {8, 96, 96},
    ["grip-horizontal"] = {8, 192, 96},
    ["grip-vertical"] = {8, 288, 96},
    ["grip"] = {8, 384, 96},
    ["group"] = {8, 480, 96},
    ["guitar"] = {8, 576, 96},
    ["ham"] = {8, 672, 96},
    ["hammer"] = {8, 768, 96},
    ["hand-coins"] = {8, 864, 96},
    ["hand-heart"] = {8, 0, 192},
    ["hand-helping"] = {8, 96, 192},
    ["hand-metal"] = {8, 192, 192},
    ["hand-platter"] = {8, 288, 192},
    ["hand"] = {8, 384, 192},
    ["handshake"] = {8, 480, 192},
    ["hard-drive-download"] = {8, 576, 192},
    ["hard-drive-upload"] = {8, 672, 192},
    ["hard-drive"] = {8, 768, 192},
    ["hard-hat"] = {8, 864, 192},
    ["hash"] = {8, 0, 288},
    ["haze"] = {8, 96, 288},
    ["hdmi-port"] = {8, 192, 288},
    ["heading-1"] = {8, 288, 288},
    ["heading-2"] = {8, 384, 288},
    ["heading-3"] = {8, 480, 288},
    ["heading-4"] = {8, 576, 288},
    ["heading-5"] = {8, 672, 288},
    ["heading-6"] = {8, 768, 288},
    ["heading"] = {8, 864, 288},
    ["headphone-off"] = {8, 0, 384},
    ["headphones"] = {8, 96, 384},
    ["headset"] = {8, 192, 384},
    ["heart-crack"] = {8, 288, 384},
    ["heart-handshake"] = {8, 384, 384},
    ["heart-off"] = {8, 480, 384},
    ["heart-pulse"] = {8, 576, 384},
    ["heart"] = {8, 672, 384},
    ["heater"] = {8, 768, 384},
    ["hexagon"] = {8, 864, 384},
    ["highlighter"] = {8, 0, 480},
    ["history"] = {8, 96, 480},
    ["hop-off"] = {8, 192, 480},
    ["hop"] = {8, 288, 480},
    ["hospital"] = {8, 384, 480},
    ["hotel"] = {8, 480, 480},
    ["hourglass"] = {8, 576, 480},
    ["house-plug"] = {8, 672, 480},
    ["house-plus"] = {8, 768, 480},
    ["house"] = {8, 864, 480},
    ["ice-cream-bowl"] = {8, 0, 576},
    ["ice-cream-cone"] = {8, 96, 576},
    ["id-card"] = {8, 192, 576},
    ["image-down"] = {8, 288, 576},
    ["image-minus"] = {8, 384, 576},
    ["image-off"] = {8, 480, 576},
    ["image-play"] = {8, 576, 576},
    ["image-plus"] = {8, 672, 576},
    ["image-up"] = {8, 768, 576},
    ["image-upscale"] = {8, 864, 576},
    ["image"] = {8, 0, 672},
    ["images"] = {8, 96, 672},
    ["import"] = {8, 192, 672},
    ["inbox"] = {8, 288, 672},
    ["indent-decrease"] = {8, 384, 672},
    ["indent-increase"] = {8, 480, 672},
    ["indian-rupee"] = {8, 576, 672},
    ["infinity"] = {8, 672, 672},
    ["info"] = {8, 768, 672},
    ["inspection-panel"] = {8, 864, 672},
    ["instagram"] = {8, 0, 768},
    ["italic"] = {8, 96, 768},
    ["iteration-ccw"] = {8, 192, 768},
    ["iteration-cw"] = {8, 288, 768},
    ["japanese-yen"] = {8, 384, 768},
    ["joystick"] = {8, 480, 768},
    ["kanban"] = {8, 576, 768},
    ["key-round"] = {8, 672, 768},
    ["key-square"] = {8, 768, 768},
    ["key"] = {8, 864, 768},
    ["keyboard-music"] = {8, 0, 864},
    ["keyboard-off"] = {8, 96, 864},
    ["keyboard"] = {8, 192, 864},
    ["lamp-ceiling"] = {8, 288, 864},
    ["lamp-desk"] = {8, 384, 864},
    ["lamp-floor"] = {8, 480, 864},
    ["lamp-wall-down"] = {8, 576, 864},
    ["lamp-wall-up"] = {8, 672, 864},
    ["lamp"] = {8, 768, 864},
    ["land-plot"] = {8, 864, 864},
    ["landmark"] = {9, 0, 0},
    ["languages"] = {9, 96, 0},
    ["laptop-minimal-check"] = {9, 192, 0},
    ["laptop-minimal"] = {9, 288, 0},
    ["laptop"] = {9, 384, 0},
    ["lasso-select"] = {9, 480, 0},
    ["lasso"] = {9, 576, 0},
    ["laugh"] = {9, 672, 0},
    ["layers-2"] = {9, 768, 0},
    ["layers-3"] = {9, 864, 0},
    ["layers"] = {9, 0, 96},
    ["layout-dashboard"] = {9, 96, 96},
    ["layout-grid"] = {9, 192, 96},
    ["layout-list"] = {9, 288, 96},
    ["layout-panel-left"] = {9, 384, 96},
    ["layout-panel-top"] = {9, 480, 96},
    ["layout-template"] = {9, 576, 96},
    ["leaf"] = {9, 672, 96},
    ["leafy-green"] = {9, 768, 96},
    ["lectern"] = {9, 864, 96},
    ["letter-text"] = {9, 0, 192},
    ["library-big"] = {9, 96, 192},
    ["library"] = {9, 192, 192},
    ["life-buoy"] = {9, 288, 192},
    ["ligature"] = {9, 384, 192},
    ["lightbulb-off"] = {9, 480, 192},
    ["lightbulb"] = {9, 576, 192},
    ["link-2-off"] = {9, 672, 192},
    ["link-2"] = {9, 768, 192},
    ["link"] = {9, 864, 192},
    ["linkedin"] = {9, 0, 288},
    ["list-check"] = {9, 96, 288},
    ["list-checks"] = {9, 192, 288},
    ["list-collapse"] = {9, 288, 288},
    ["list-end"] = {9, 384, 288},
    ["list-filter-plus"] = {9, 480, 288},
    ["list-filter"] = {9, 576, 288},
    ["list-minus"] = {9, 672, 288},
    ["list-music"] = {9, 768, 288},
    ["list-ordered"] = {9, 864, 288},
    ["list-plus"] = {9, 0, 384},
    ["list-restart"] = {9, 96, 384},
    ["list-start"] = {9, 192, 384},
    ["list-todo"] = {9, 288, 384},
    ["list-tree"] = {9, 384, 384},
    ["list-video"] = {9, 480, 384},
    ["list-x"] = {9, 576, 384},
    ["list"] = {9, 672, 384},
    ["loader-circle"] = {9, 768, 384},
    ["loader-pinwheel"] = {9, 864, 384},
    ["loader"] = {9, 0, 480},
    ["locate-fixed"] = {9, 96, 480},
    ["locate-off"] = {9, 192, 480},
    ["locate"] = {9, 288, 480},
    ["lock-keyhole-open"] = {9, 384, 480},
    ["lock-keyhole"] = {9, 480, 480},
    ["lock-open"] = {9, 576, 480},
    ["lock"] = {9, 672, 480},
    ["log-in"] = {9, 768, 480},
    ["log-out"] = {9, 864, 480},
    ["logs"] = {9, 0, 576},
    ["lollipop"] = {9, 96, 576},
    ["luggage"] = {9, 192, 576},
    ["magnet"] = {9, 288, 576},
    ["mail-check"] = {9, 384, 576},
    ["mail-minus"] = {9, 480, 576},
    ["mail-open"] = {9, 576, 576},
    ["mail-plus"] = {9, 672, 576},
    ["mail-question"] = {9, 768, 576},
    ["mail-search"] = {9, 864, 576},
    ["mail-warning"] = {9, 0, 672},
    ["mail-x"] = {9, 96, 672},
    ["mail"] = {9, 192, 672},
    ["mailbox"] = {9, 288, 672},
    ["mails"] = {9, 384, 672},
    ["map-pin-check-inside"] = {9, 480, 672},
    ["map-pin-check"] = {9, 576, 672},
    ["map-pin-house"] = {9, 672, 672},
    ["map-pin-minus-inside"] = {9, 768, 672},
    ["map-pin-minus"] = {9, 864, 672},
    ["map-pin-off"] = {9, 0, 768},
    ["map-pin-plus-inside"] = {9, 96, 768},
    ["map-pin-plus"] = {9, 192, 768},
    ["map-pin-x-inside"] = {9, 288, 768},
    ["map-pin-x"] = {9, 384, 768},
    ["map-pin"] = {9, 480, 768},
    ["map-pinned"] = {9, 576, 768},
    ["map"] = {9, 672, 768},
    ["martini"] = {9, 768, 768},
    ["maximize-2"] = {9, 864, 768},
    ["maximize"] = {9, 0, 864},
    ["medal"] = {9, 96, 864},
    ["megaphone-off"] = {9, 192, 864},
    ["megaphone"] = {9, 288, 864},
    ["meh"] = {9, 384, 864},
    ["memory-stick"] = {9, 480, 864},
    ["menu"] = {9, 576, 864},
    ["merge"] = {9, 672, 864},
    ["message-circle-code"] = {9, 768, 864},
    ["message-circle-dashed"] = {9, 864, 864},
    ["message-circle-heart"] = {10, 0, 0},
    ["message-circle-more"] = {10, 96, 0},
    ["message-circle-off"] = {10, 192, 0},
    ["message-circle-plus"] = {10, 288, 0},
    ["message-circle-question"] = {10, 384, 0},
    ["message-circle-reply"] = {10, 480, 0},
    ["message-circle-warning"] = {10, 576, 0},
    ["message-circle-x"] = {10, 672, 0},
    ["message-circle"] = {10, 768, 0},
    ["message-square-code"] = {10, 864, 0},
    ["message-square-dashed"] = {10, 0, 96},
    ["message-square-diff"] = {10, 96, 96},
    ["message-square-dot"] = {10, 192, 96},
    ["message-square-heart"] = {10, 288, 96},
    ["message-square-lock"] = {10, 384, 96},
    ["message-square-more"] = {10, 480, 96},
    ["message-square-off"] = {10, 576, 96},
    ["message-square-plus"] = {10, 672, 96},
    ["message-square-quote"] = {10, 768, 96},
    ["message-square-reply"] = {10, 864, 96},
    ["message-square-share"] = {10, 0, 192},
    ["message-square-text"] = {10, 96, 192},
    ["message-square-warning"] = {10, 192, 192},
    ["message-square-x"] = {10, 288, 192},
    ["message-square"] = {10, 384, 192},
    ["messages-square"] = {10, 480, 192},
    ["mic-off"] = {10, 576, 192},
    ["mic-vocal"] = {10, 672, 192},
    ["mic"] = {10, 768, 192},
    ["microchip"] = {10, 864, 192},
    ["microscope"] = {10, 0, 288},
    ["microwave"] = {10, 96, 288},
    ["milestone"] = {10, 192, 288},
    ["milk-off"] = {10, 288, 288},
    ["milk"] = {10, 384, 288},
    ["minimize-2"] = {10, 480, 288},
    ["minimize"] = {10, 576, 288},
    ["minus"] = {10, 672, 288},
    ["monitor-check"] = {10, 768, 288},
    ["monitor-cog"] = {10, 864, 288},
    ["monitor-dot"] = {10, 0, 384},
    ["monitor-down"] = {10, 96, 384},
    ["monitor-off"] = {10, 192, 384},
    ["monitor-pause"] = {10, 288, 384},
    ["monitor-play"] = {10, 384, 384},
    ["monitor-smartphone"] = {10, 480, 384},
    ["monitor-speaker"] = {10, 576, 384},
    ["monitor-stop"] = {10, 672, 384},
    ["monitor-up"] = {10, 768, 384},
    ["monitor-x"] = {10, 864, 384},
    ["monitor"] = {10, 0, 480},
    ["moon-star"] = {10, 96, 480},
    ["moon"] = {10, 192, 480},
    ["mountain-snow"] = {10, 288, 480},
    ["mountain"] = {10, 384, 480},
    ["mouse-off"] = {10, 480, 480},
    ["mouse-pointer-2"] = {10, 576, 480},
    ["mouse-pointer-ban"] = {10, 672, 480},
    ["mouse-pointer-click"] = {10, 768, 480},
    ["mouse-pointer"] = {10, 864, 480},
    ["mouse"] = {10, 0, 576},
    ["move-3d"] = {10, 96, 576},
    ["move-diagonal-2"] = {10, 192, 576},
    ["move-diagonal"] = {10, 288, 576},
    ["move-down-left"] = {10, 384, 576},
    ["move-down-right"] = {10, 480, 576},
    ["move-down"] = {10, 576, 576},
    ["move-horizontal"] = {10, 672, 576},
    ["move-left"] = {10, 768, 576},
    ["move-right"] = {10, 864, 576},
    ["move-up-left"] = {10, 0, 672},
    ["move-up-right"] = {10, 96, 672},
    ["move-up"] = {10, 192, 672},
    ["move-vertical"] = {10, 288, 672},
    ["move"] = {10, 384, 672},
    ["music-2"] = {10, 480, 672},
    ["music-3"] = {10, 576, 672},
    ["music-4"] = {10, 672, 672},
    ["music"] = {10, 768, 672},
    ["navigation-2-off"] = {10, 864, 672},
    ["navigation-2"] = {10, 0, 768},
    ["navigation-off"] = {10, 96, 768},
    ["navigation"] = {10, 192, 768},
    ["network"] = {10, 288, 768},
    ["newspaper"] = {10, 384, 768},
    ["nfc"] = {10, 480, 768},
    ["notebook-pen"] = {10, 576, 768},
    ["notebook-tabs"] = {10, 672, 768},
    ["notebook-text"] = {10, 768, 768},
    ["notebook"] = {10, 864, 768},
    ["notepad-text-dashed"] = {10, 0, 864},
    ["notepad-text"] = {10, 96, 864},
    ["nut-off"] = {10, 192, 864},
    ["nut"] = {10, 288, 864},
    ["octagon-alert"] = {10, 384, 864},
    ["octagon-minus"] = {10, 480, 864},
    ["octagon-pause"] = {10, 576, 864},
    ["octagon-x"] = {10, 672, 864},
    ["octagon"] = {10, 768, 864},
    ["omega"] = {10, 864, 864},
    ["option"] = {11, 0, 0},
    ["orbit"] = {11, 96, 0},
    ["origami"] = {11, 192, 0},
    ["package-2"] = {11, 288, 0},
    ["package-check"] = {11, 384, 0},
    ["package-minus"] = {11, 480, 0},
    ["package-open"] = {11, 576, 0},
    ["package-plus"] = {11, 672, 0},
    ["package-search"] = {11, 768, 0},
    ["package-x"] = {11, 864, 0},
    ["package"] = {11, 0, 96},
    ["paint-bucket"] = {11, 96, 96},
    ["paint-roller"] = {11, 192, 96},
    ["paintbrush-vertical"] = {11, 288, 96},
    ["paintbrush"] = {11, 384, 96},
    ["palette"] = {11, 480, 96},
    ["panel-bottom-close"] = {11, 576, 96},
    ["panel-bottom-dashed"] = {11, 672, 96},
    ["panel-bottom-open"] = {11, 768, 96},
    ["panel-bottom"] = {11, 864, 96},
    ["panel-left-close"] = {11, 0, 192},
    ["panel-left-dashed"] = {11, 96, 192},
    ["panel-left-open"] = {11, 192, 192},
    ["panel-left"] = {11, 288, 192},
    ["panel-right-close"] = {11, 384, 192},
    ["panel-right-dashed"] = {11, 480, 192},
    ["panel-right-open"] = {11, 576, 192},
    ["panel-right"] = {11, 672, 192},
    ["panel-top-close"] = {11, 768, 192},
    ["panel-top-dashed"] = {11, 864, 192},
    ["panel-top-open"] = {11, 0, 288},
    ["panel-top"] = {11, 96, 288},
    ["panels-left-bottom"] = {11, 192, 288},
    ["panels-right-bottom"] = {11, 288, 288},
    ["panels-top-left"] = {11, 384, 288},
    ["paperclip"] = {11, 480, 288},
    ["parentheses"] = {11, 576, 288},
    ["parking-meter"] = {11, 672, 288},
    ["party-popper"] = {11, 768, 288},
    ["pause"] = {11, 864, 288},
    ["paw-print"] = {11, 0, 384},
    ["pc-case"] = {11, 96, 384},
    ["pen-line"] = {11, 192, 384},
    ["pen-off"] = {11, 288, 384},
    ["pen-tool"] = {11, 384, 384},
    ["pen"] = {11, 480, 384},
    ["pencil-line"] = {11, 576, 384},
    ["pencil-off"] = {11, 672, 384},
    ["pencil-ruler"] = {11, 768, 384},
    ["pencil"] = {11, 864, 384},
    ["pentagon"] = {11, 0, 480},
    ["percent"] = {11, 96, 480},
    ["person-standing"] = {11, 192, 480},
    ["philippine-peso"] = {11, 288, 480},
    ["phone-call"] = {11, 384, 480},
    ["phone-forwarded"] = {11, 480, 480},
    ["phone-incoming"] = {11, 576, 480},
    ["phone-missed"] = {11, 672, 480},
    ["phone-off"] = {11, 768, 480},
    ["phone-outgoing"] = {11, 864, 480},
    ["phone"] = {11, 0, 576},
    ["pi"] = {11, 96, 576},
    ["piano"] = {11, 192, 576},
    ["pickaxe"] = {11, 288, 576},
    ["picture-in-picture-2"] = {11, 384, 576},
    ["picture-in-picture"] = {11, 480, 576},
    ["piggy-bank"] = {11, 576, 576},
    ["pilcrow-left"] = {11, 672, 576},
    ["pilcrow-right"] = {11, 768, 576},
    ["pilcrow"] = {11, 864, 576},
    ["pill-bottle"] = {11, 0, 672},
    ["pill"] = {11, 96, 672},
    ["pin-off"] = {11, 192, 672},
    ["pin"] = {11, 288, 672},
    ["pipette"] = {11, 384, 672},
    ["pizza"] = {11, 480, 672},
    ["plane-landing"] = {11, 576, 672},
    ["plane-takeoff"] = {11, 672, 672},
    ["plane"] = {11, 768, 672},
    ["play"] = {11, 864, 672},
    ["plug-2"] = {11, 0, 768},
    ["plug-zap"] = {11, 96, 768},
    ["plug"] = {11, 192, 768},
    ["plus"] = {11, 288, 768},
    ["pocket-knife"] = {11, 384, 768},
    ["pocket"] = {11, 480, 768},
    ["podcast"] = {11, 576, 768},
    ["pointer-off"] = {11, 672, 768},
    ["pointer"] = {11, 768, 768},
    ["popcorn"] = {11, 864, 768},
    ["popsicle"] = {11, 0, 864},
    ["pound-sterling"] = {11, 96, 864},
    ["power-off"] = {11, 192, 864},
    ["power"] = {11, 288, 864},
    ["presentation"] = {11, 384, 864},
    ["printer-check"] = {11, 480, 864},
    ["printer"] = {11, 576, 864},
    ["projector"] = {11, 672, 864},
    ["proportions"] = {11, 768, 864},
    ["puzzle"] = {11, 864, 864},
    ["pyramid"] = {12, 0, 0},
    ["qr-code"] = {12, 96, 0},
    ["quote"] = {12, 192, 0},
    ["rabbit"] = {12, 288, 0},
    ["radar"] = {12, 384, 0},
    ["radiation"] = {12, 480, 0},
    ["radical"] = {12, 576, 0},
    ["radio-receiver"] = {12, 672, 0},
    ["radio-tower"] = {12, 768, 0},
    ["radio"] = {12, 864, 0},
    ["radius"] = {12, 0, 96},
    ["rail-symbol"] = {12, 96, 96},
    ["rainbow"] = {12, 192, 96},
    ["rat"] = {12, 288, 96},
    ["ratio"] = {12, 384, 96},
    ["receipt-cent"] = {12, 480, 96},
    ["receipt-euro"] = {12, 576, 96},
    ["receipt-indian-rupee"] = {12, 672, 96},
    ["receipt-japanese-yen"] = {12, 768, 96},
    ["receipt-pound-sterling"] = {12, 864, 96},
    ["receipt-russian-ruble"] = {12, 0, 192},
    ["receipt-swiss-franc"] = {12, 96, 192},
    ["receipt-text"] = {12, 192, 192},
    ["receipt"] = {12, 288, 192},
    ["rectangle-ellipsis"] = {12, 384, 192},
    ["rectangle-horizontal"] = {12, 480, 192},
    ["rectangle-vertical"] = {12, 576, 192},
    ["recycle"] = {12, 672, 192},
    ["redo-2"] = {12, 768, 192},
    ["redo-dot"] = {12, 864, 192},
    ["redo"] = {12, 0, 288},
    ["refresh-ccw-dot"] = {12, 96, 288},
    ["refresh-ccw"] = {12, 192, 288},
    ["refresh-cw-off"] = {12, 288, 288},
    ["refresh-cw"] = {12, 384, 288},
    ["refrigerator"] = {12, 480, 288},
    ["regex"] = {12, 576, 288},
    ["remove-formatting"] = {12, 672, 288},
    ["repeat-1"] = {12, 768, 288},
    ["repeat-2"] = {12, 864, 288},
    ["repeat"] = {12, 0, 384},
    ["replace-all"] = {12, 96, 384},
    ["replace"] = {12, 192, 384},
    ["reply-all"] = {12, 288, 384},
    ["reply"] = {12, 384, 384},
    ["rewind"] = {12, 480, 384},
    ["ribbon"] = {12, 576, 384},
    ["rocket"] = {12, 672, 384},
    ["rocking-chair"] = {12, 768, 384},
    ["roller-coaster"] = {12, 864, 384},
    ["rotate-3d"] = {12, 0, 480},
    ["rotate-ccw-square"] = {12, 96, 480},
    ["rotate-ccw"] = {12, 192, 480},
    ["rotate-cw-square"] = {12, 288, 480},
    ["rotate-cw"] = {12, 384, 480},
    ["route-off"] = {12, 480, 480},
    ["route"] = {12, 576, 480},
    ["router"] = {12, 672, 480},
    ["rows-2"] = {12, 768, 480},
    ["rows-3"] = {12, 864, 480},
    ["rows-4"] = {12, 0, 576},
    ["rss"] = {12, 96, 576},
    ["ruler"] = {12, 192, 576},
    ["russian-ruble"] = {12, 288, 576},
    ["sailboat"] = {12, 384, 576},
    ["salad"] = {12, 480, 576},
    ["sandwich"] = {12, 576, 576},
    ["satellite-dish"] = {12, 672, 576},
    ["satellite"] = {12, 768, 576},
    ["save-all"] = {12, 864, 576},
    ["save-off"] = {12, 0, 672},
    ["save"] = {12, 96, 672},
    ["scale-3d"] = {12, 192, 672},
    ["scale"] = {12, 288, 672},
    ["scaling"] = {12, 384, 672},
    ["scan-barcode"] = {12, 480, 672},
    ["scan-eye"] = {12, 576, 672},
    ["scan-face"] = {12, 672, 672},
    ["scan-heart"] = {12, 768, 672},
    ["scan-line"] = {12, 864, 672},
    ["scan-qr-code"] = {12, 0, 768},
    ["scan-search"] = {12, 96, 768},
    ["scan-text"] = {12, 192, 768},
    ["scan"] = {12, 288, 768},
    ["school"] = {12, 384, 768},
    ["scissors-line-dashed"] = {12, 480, 768},
    ["scissors"] = {12, 576, 768},
    ["screen-share-off"] = {12, 672, 768},
    ["screen-share"] = {12, 768, 768},
    ["scroll-text"] = {12, 864, 768},
    ["scroll"] = {12, 0, 864},
    ["search-check"] = {12, 96, 864},
    ["search-code"] = {12, 192, 864},
    ["search-slash"] = {12, 288, 864},
    ["search-x"] = {12, 384, 864},
    ["search"] = {12, 480, 864},
    ["section"] = {12, 576, 864},
    ["send-horizontal"] = {12, 672, 864},
    ["send-to-back"] = {12, 768, 864},
    ["send"] = {12, 864, 864},
    ["separator-horizontal"] = {13, 0, 0},
    ["separator-vertical"] = {13, 96, 0},
    ["server-cog"] = {13, 192, 0},
    ["server-crash"] = {13, 288, 0},
    ["server-off"] = {13, 384, 0},
    ["server"] = {13, 480, 0},
    ["settings-2"] = {13, 576, 0},
    ["settings"] = {13, 672, 0},
    ["shapes"] = {13, 768, 0},
    ["share-2"] = {13, 864, 0},
    ["share"] = {13, 0, 96},
    ["sheet"] = {13, 96, 96},
    ["shell"] = {13, 192, 96},
    ["shield-alert"] = {13, 288, 96},
    ["shield-ban"] = {13, 384, 96},
    ["shield-check"] = {13, 480, 96},
    ["shield-ellipsis"] = {13, 576, 96},
    ["shield-half"] = {13, 672, 96},
    ["shield-minus"] = {13, 768, 96},
    ["shield-off"] = {13, 864, 96},
    ["shield-plus"] = {13, 0, 192},
    ["shield-question"] = {13, 96, 192},
    ["shield-x"] = {13, 192, 192},
    ["shield"] = {13, 288, 192},
    ["ship-wheel"] = {13, 384, 192},
    ["ship"] = {13, 480, 192},
    ["shirt"] = {13, 576, 192},
    ["shopping-bag"] = {13, 672, 192},
    ["shopping-basket"] = {13, 768, 192},
    ["shopping-cart"] = {13, 864, 192},
    ["shovel"] = {13, 0, 288},
    ["shower-head"] = {13, 96, 288},
    ["shrink"] = {13, 192, 288},
    ["shrub"] = {13, 288, 288},
    ["shuffle"] = {13, 384, 288},
    ["sigma"] = {13, 480, 288},
    ["signal-high"] = {13, 576, 288},
    ["signal-low"] = {13, 672, 288},
    ["signal-medium"] = {13, 768, 288},
    ["signal-zero"] = {13, 864, 288},
    ["signal"] = {13, 0, 384},
    ["signature"] = {13, 96, 384},
    ["signpost-big"] = {13, 192, 384},
    ["signpost"] = {13, 288, 384},
    ["siren"] = {13, 384, 384},
    ["skip-back"] = {13, 480, 384},
    ["skip-forward"] = {13, 576, 384},
    ["skull"] = {13, 672, 384},
    ["slack"] = {13, 768, 384},
    ["slash"] = {13, 864, 384},
    ["slice"] = {13, 0, 480},
    ["sliders-horizontal"] = {13, 96, 480},
    ["sliders-vertical"] = {13, 192, 480},
    ["smartphone-charging"] = {13, 288, 480},
    ["smartphone-nfc"] = {13, 384, 480},
    ["smartphone"] = {13, 480, 480},
    ["smile-plus"] = {13, 576, 480},
    ["smile"] = {13, 672, 480},
    ["snail"] = {13, 768, 480},
    ["snowflake"] = {13, 864, 480},
    ["sofa"] = {13, 0, 576},
    ["soup"] = {13, 96, 576},
    ["space"] = {13, 192, 576},
    ["spade"] = {13, 288, 576},
    ["sparkle"] = {13, 384, 576},
    ["sparkles"] = {13, 480, 576},
    ["speaker"] = {13, 576, 576},
    ["speech"] = {13, 672, 576},
    ["spell-check-2"] = {13, 768, 576},
    ["spell-check"] = {13, 864, 576},
    ["spline"] = {13, 0, 672},
    ["split"] = {13, 96, 672},
    ["spray-can"] = {13, 192, 672},
    ["sprout"] = {13, 288, 672},
    ["square-activity"] = {13, 384, 672},
    ["square-arrow-down-left"] = {13, 480, 672},
    ["square-arrow-down-right"] = {13, 576, 672},
    ["square-arrow-down"] = {13, 672, 672},
    ["square-arrow-left"] = {13, 768, 672},
    ["square-arrow-out-down-left"] = {13, 864, 672},
    ["square-arrow-out-down-right"] = {13, 0, 768},
    ["square-arrow-out-up-left"] = {13, 96, 768},
    ["square-arrow-out-up-right"] = {13, 192, 768},
    ["square-arrow-right"] = {13, 288, 768},
    ["square-arrow-up-left"] = {13, 384, 768},
    ["square-arrow-up-right"] = {13, 480, 768},
    ["square-arrow-up"] = {13, 576, 768},
    ["square-asterisk"] = {13, 672, 768},
    ["square-bottom-dashed-scissors"] = {13, 768, 768},
    ["square-chart-gantt"] = {13, 864, 768},
    ["square-check-big"] = {13, 0, 864},
    ["square-check"] = {13, 96, 864},
    ["square-chevron-down"] = {13, 192, 864},
    ["square-chevron-left"] = {13, 288, 864},
    ["square-chevron-right"] = {13, 384, 864},
    ["square-chevron-up"] = {13, 480, 864},
    ["square-code"] = {13, 576, 864},
    ["square-dashed-bottom-code"] = {13, 672, 864},
    ["square-dashed-bottom"] = {13, 768, 864},
    ["square-dashed-kanban"] = {13, 864, 864},
    ["square-dashed-mouse-pointer"] = {14, 0, 0},
    ["square-dashed"] = {14, 96, 0},
    ["square-divide"] = {14, 192, 0},
    ["square-dot"] = {14, 288, 0},
    ["square-equal"] = {14, 384, 0},
    ["square-function"] = {14, 480, 0},
    ["square-kanban"] = {14, 576, 0},
    ["square-library"] = {14, 672, 0},
    ["square-m"] = {14, 768, 0},
    ["square-menu"] = {14, 864, 0},
    ["square-minus"] = {14, 0, 96},
    ["square-mouse-pointer"] = {14, 96, 96},
    ["square-parking-off"] = {14, 192, 96},
    ["square-parking"] = {14, 288, 96},
    ["square-pen"] = {14, 384, 96},
    ["square-percent"] = {14, 480, 96},
    ["square-pi"] = {14, 576, 96},
    ["square-pilcrow"] = {14, 672, 96},
    ["square-play"] = {14, 768, 96},
    ["square-plus"] = {14, 864, 96},
    ["square-power"] = {14, 0, 192},
    ["square-radical"] = {14, 96, 192},
    ["square-scissors"] = {14, 192, 192},
    ["square-sigma"] = {14, 288, 192},
    ["square-slash"] = {14, 384, 192},
    ["square-split-horizontal"] = {14, 480, 192},
    ["square-split-vertical"] = {14, 576, 192},
    ["square-square"] = {14, 672, 192},
    ["square-stack"] = {14, 768, 192},
    ["square-terminal"] = {14, 864, 192},
    ["square-user-round"] = {14, 0, 288},
    ["square-user"] = {14, 96, 288},
    ["square-x"] = {14, 192, 288},
    ["square"] = {14, 288, 288},
    ["squircle"] = {14, 384, 288},
    ["squirrel"] = {14, 480, 288},
    ["stamp"] = {14, 576, 288},
    ["star-half"] = {14, 672, 288},
    ["star-off"] = {14, 768, 288},
    ["star"] = {14, 864, 288},
    ["step-back"] = {14, 0, 384},
    ["step-forward"] = {14, 96, 384},
    ["stethoscope"] = {14, 192, 384},
    ["sticker"] = {14, 288, 384},
    ["sticky-note"] = {14, 384, 384},
    ["store"] = {14, 480, 384},
    ["stretch-horizontal"] = {14, 576, 384},
    ["stretch-vertical"] = {14, 672, 384},
    ["strikethrough"] = {14, 768, 384},
    ["subscript"] = {14, 864, 384},
    ["sun-dim"] = {14, 0, 480},
    ["sun-medium"] = {14, 96, 480},
    ["sun-moon"] = {14, 192, 480},
    ["sun-snow"] = {14, 288, 480},
    ["sun"] = {14, 384, 480},
    ["sunrise"] = {14, 480, 480},
    ["sunset"] = {14, 576, 480},
    ["superscript"] = {14, 672, 480},
    ["swatch-book"] = {14, 768, 480},
    ["swiss-franc"] = {14, 864, 480},
    ["switch-camera"] = {14, 0, 576},
    ["sword"] = {14, 96, 576},
    ["swords"] = {14, 192, 576},
    ["syringe"] = {14, 288, 576},
    ["table-2"] = {14, 384, 576},
    ["table-cells-merge"] = {14, 480, 576},
    ["table-cells-split"] = {14, 576, 576},
    ["table-columns-split"] = {14, 672, 576},
    ["table-of-contents"] = {14, 768, 576},
    ["table-properties"] = {14, 864, 576},
    ["table-rows-split"] = {14, 0, 672},
    ["table"] = {14, 96, 672},
    ["tablet-smartphone"] = {14, 192, 672},
    ["tablet"] = {14, 288, 672},
    ["tablets"] = {14, 384, 672},
    ["tag"] = {14, 480, 672},
    ["tags"] = {14, 576, 672},
    ["tally-1"] = {14, 672, 672},
    ["tally-2"] = {14, 768, 672},
    ["tally-3"] = {14, 864, 672},
    ["tally-4"] = {14, 0, 768},
    ["tally-5"] = {14, 96, 768},
    ["tangent"] = {14, 192, 768},
    ["target"] = {14, 288, 768},
    ["telescope"] = {14, 384, 768},
    ["tent-tree"] = {14, 480, 768},
    ["tent"] = {14, 576, 768},
    ["terminal"] = {14, 672, 768},
    ["test-tube-diagonal"] = {14, 768, 768},
    ["test-tube"] = {14, 864, 768},
    ["test-tubes"] = {14, 0, 864},
    ["text-cursor-input"] = {14, 96, 864},
    ["text-cursor"] = {14, 192, 864},
    ["text-quote"] = {14, 288, 864},
    ["text-search"] = {14, 384, 864},
    ["text-select"] = {14, 480, 864},
    ["text"] = {14, 576, 864},
    ["theater"] = {14, 672, 864},
    ["thermometer-snowflake"] = {14, 768, 864},
    ["thermometer-sun"] = {14, 864, 864},
    ["thermometer"] = {15, 0, 0},
    ["thumbs-down"] = {15, 96, 0},
    ["thumbs-up"] = {15, 192, 0},
    ["ticket-check"] = {15, 288, 0},
    ["ticket-minus"] = {15, 384, 0},
    ["ticket-percent"] = {15, 480, 0},
    ["ticket-plus"] = {15, 576, 0},
    ["ticket-slash"] = {15, 672, 0},
    ["ticket-x"] = {15, 768, 0},
    ["ticket"] = {15, 864, 0},
    ["tickets-plane"] = {15, 0, 96},
    ["tickets"] = {15, 96, 96},
    ["timer-off"] = {15, 192, 96},
    ["timer-reset"] = {15, 288, 96},
    ["timer"] = {15, 384, 96},
    ["toggle-left"] = {15, 480, 96},
    ["toggle-right"] = {15, 576, 96},
    ["toilet"] = {15, 672, 96},
    ["tornado"] = {15, 768, 96},
    ["torus"] = {15, 864, 96},
    ["touchpad-off"] = {15, 0, 192},
    ["touchpad"] = {15, 96, 192},
    ["tower-control"] = {15, 192, 192},
    ["toy-brick"] = {15, 288, 192},
    ["tractor"] = {15, 384, 192},
    ["traffic-cone"] = {15, 480, 192},
    ["train-front-tunnel"] = {15, 576, 192},
    ["train-front"] = {15, 672, 192},
    ["train-track"] = {15, 768, 192},
    ["tram-front"] = {15, 864, 192},
    ["trash-2"] = {15, 0, 288},
    ["trash"] = {15, 96, 288},
    ["tree-deciduous"] = {15, 192, 288},
    ["tree-palm"] = {15, 288, 288},
    ["tree-pine"] = {15, 384, 288},
    ["trees"] = {15, 480, 288},
    ["trello"] = {15, 576, 288},
    ["trending-down"] = {15, 672, 288},
    ["trending-up-down"] = {15, 768, 288},
    ["trending-up"] = {15, 864, 288},
    ["triangle-alert"] = {15, 0, 384},
    ["triangle-right"] = {15, 96, 384},
    ["triangle"] = {15, 192, 384},
    ["trophy"] = {15, 288, 384},
    ["truck"] = {15, 384, 384},
    ["turtle"] = {15, 480, 384},
    ["tv-minimal-play"] = {15, 576, 384},
    ["tv-minimal"] = {15, 672, 384},
    ["tv"] = {15, 768, 384},
    ["twitch"] = {15, 864, 384},
    ["twitter"] = {15, 0, 480},
    ["type-outline"] = {15, 96, 480},
    ["type"] = {15, 192, 480},
    ["umbrella-off"] = {15, 288, 480},
    ["umbrella"] = {15, 384, 480},
    ["underline"] = {15, 480, 480},
    ["undo-2"] = {15, 576, 480},
    ["undo-dot"] = {15, 672, 480},
    ["undo"] = {15, 768, 480},
    ["unfold-horizontal"] = {15, 864, 480},
    ["unfold-vertical"] = {15, 0, 576},
    ["ungroup"] = {15, 96, 576},
    ["university"] = {15, 192, 576},
    ["unlink-2"] = {15, 288, 576},
    ["unlink"] = {15, 384, 576},
    ["unplug"] = {15, 480, 576},
    ["upload"] = {15, 576, 576},
    ["usb"] = {15, 672, 576},
    ["user-check"] = {15, 768, 576},
    ["user-cog"] = {15, 864, 576},
    ["user-minus"] = {15, 0, 672},
    ["user-pen"] = {15, 96, 672},
    ["user-plus"] = {15, 192, 672},
    ["user-round-check"] = {15, 288, 672},
    ["user-round-cog"] = {15, 384, 672},
    ["user-round-minus"] = {15, 480, 672},
    ["user-round-pen"] = {15, 576, 672},
    ["user-round-plus"] = {15, 672, 672},
    ["user-round-search"] = {15, 768, 672},
    ["user-round-x"] = {15, 864, 672},
    ["user-round"] = {15, 0, 768},
    ["user-search"] = {15, 96, 768},
    ["user-x"] = {15, 192, 768},
    ["user"] = {15, 288, 768},
    ["users-round"] = {15, 384, 768},
    ["users"] = {15, 480, 768},
    ["utensils-crossed"] = {15, 576, 768},
    ["utensils"] = {15, 672, 768},
    ["utility-pole"] = {15, 768, 768},
    ["variable"] = {15, 864, 768},
    ["vault"] = {15, 0, 864},
    ["vegan"] = {15, 96, 864},
    ["venetian-mask"] = {15, 192, 864},
    ["vibrate-off"] = {15, 288, 864},
    ["vibrate"] = {15, 384, 864},
    ["video-off"] = {15, 480, 864},
    ["video"] = {15, 576, 864},
    ["videotape"] = {15, 672, 864},
    ["view"] = {15, 768, 864},
    ["voicemail"] = {15, 864, 864},
    ["volleyball"] = {16, 0, 0},
    ["volume-1"] = {16, 96, 0},
    ["volume-2"] = {16, 192, 0},
    ["volume-off"] = {16, 288, 0},
    ["volume-x"] = {16, 384, 0},
    ["volume"] = {16, 480, 0},
    ["vote"] = {16, 576, 0},
    ["wallet-cards"] = {16, 672, 0},
    ["wallet-minimal"] = {16, 768, 0},
    ["wallet"] = {16, 864, 0},
    ["wallpaper"] = {16, 0, 96},
    ["wand-sparkles"] = {16, 96, 96},
    ["wand"] = {16, 192, 96},
    ["warehouse"] = {16, 288, 96},
    ["washing-machine"] = {16, 384, 96},
    ["watch"] = {16, 480, 96},
    ["waves-ladder"] = {16, 576, 96},
    ["waves"] = {16, 672, 96},
    ["waypoints"] = {16, 768, 96},
    ["webcam"] = {16, 864, 96},
    ["webhook-off"] = {16, 0, 192},
    ["webhook"] = {16, 96, 192},
    ["weight"] = {16, 192, 192},
    ["wheat-off"] = {16, 288, 192},
    ["wheat"] = {16, 384, 192},
    ["whole-word"] = {16, 480, 192},
    ["wifi-high"] = {16, 576, 192},
    ["wifi-low"] = {16, 672, 192},
    ["wifi-off"] = {16, 768, 192},
    ["wifi-zero"] = {16, 864, 192},
    ["wifi"] = {16, 0, 288},
    ["wind-arrow-down"] = {16, 96, 288},
    ["wind"] = {16, 192, 288},
    ["wine-off"] = {16, 288, 288},
    ["wine"] = {16, 384, 288},
    ["workflow"] = {16, 480, 288},
    ["worm"] = {16, 576, 288},
    ["wrap-text"] = {16, 672, 288},
    ["wrench"] = {16, 768, 288},
    ["x"] = {16, 864, 288},
    ["youtube"] = {16, 0, 384},
    ["zap-off"] = {16, 96, 384},
    ["zap"] = {16, 192, 384},
    ["zoom-in"] = {16, 288, 384},
    ["zoom-out"] = {16, 384, 384},
    ["discord"] = {17, 0, 0},
}
local function iconId(name)
    if type(name) == "number" then return "rbxassetid://" .. tostring(name) end
    if type(name) ~= "string" then return "rbxassetid://" .. Icons["layout-dashboard"] end
    if name:match("^rbxassetid://") then return name end
    local key = name:lower():gsub("^lucide%-", ""):gsub("^phosphor%-", ""):gsub("_", "-")
    local replacements = {
        ["currency"] = "coins", ["tools"] = "settings", ["gamepad"] = "gamepad-2",
        ["description"] = "book-open", ["cash"] = "wallet", ["chart"] = "bar-chart",
        ["flame"] = "rocket", ["star"] = "crown", ["script"] = "terminal",
        ["scroll"] = "book-open"
    }
    key = replacements[key] or key
    if Icons[key] then return "rbxassetid://" .. Icons[key] end
    local sprite = SpriteIcons[key]
    if sprite then
        return SpriteSheets[sprite[1]], Vector2.new(sprite[2], sprite[3]), Vector2.new(96, 96)
    end
    return "rbxassetid://" .. Icons["layout-dashboard"]
end

function Library:Window(config)
    config = config or {}
    local name = tostring(config.Title or "Macro Hub")
    local keybind = config.Config and config.Config.Keybind or Enum.KeyCode.RightShift
    local requested = config.Config and config.Config.Size or UDim2.fromOffset(740, 480)
    local width = math.max(560, requested.X.Offset > 0 and requested.X.Offset or 740)
    local height = math.max(380, requested.Y.Offset > 0 and requested.Y.Offset or 480)
    local selectedTheme = tostring(config.Theme or "Dark"):lower():find("light", 1, true) and "Light" or "Dark"
    local palette = Palettes[selectedTheme]
    local registered, connections, tabs = {}, {}, {}
    local alive, selected, minimized, maximized, oldSize = true, nil, false, false, nil
    local globalStatus = "Idle"
    local profileStats = {Level = 0, Coins = 0, Gems = 0, Wins = 0, Losses = 0}
    local profileView
    local refreshProfileStats
    local refreshBadges
    local refreshStatusHeader
    local floatingSize = math.clamp(tonumber(config.Config and config.Config.FloatingIconSize) or 96, 56, 144)
    local function listen(signal, callback)
        local c = signal:Connect(callback)
        table.insert(connections, c)
        return c
    end
    local function themed(object, property, key)
        object[property] = palette[key]
        table.insert(registered, {object, property, key})
        return object
    end
    local function makeText(parent, value, size, bold, colorKey)
        local t = create("TextLabel", {
            Text = tostring(value or ""), BackgroundTransparency = 1, BorderSizePixel = 0,
            Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
            TextSize = size or 13, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, RichText = true
        }, parent)
        themed(t, "TextColor3", colorKey or "Text")
        return t
    end
    local function makeIcon(parent, value, point, size, colored)
        local asset, rectPosition, rectSize = iconId(value)
        local image = create("ImageLabel", {
            Image = asset, ImageRectOffset = rectPosition or Vector2.new(0, 0),
            ImageRectSize = rectSize or Vector2.new(0, 0), BackgroundTransparency = 1,
            Position = point or UDim2.new(), Size = UDim2.fromOffset(size or 20, size or 20),
            ScaleType = Enum.ScaleType.Fit
        }, parent)
        themed(image, "ImageColor3", colored or "Sub")
        return image
    end
    local function makeStroke(parent)
        local s = create("UIStroke", {Thickness = 1, Transparency = .25, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, parent)
        themed(s, "Color", "Stroke")
        return s
    end
    local coreGui = game:GetService("CoreGui")
    for _, container in ipairs({coreGui, playerGui}) do
        for _, guiName in ipairs({"MacroHubUI", "MacroHubFloatingUI"}) do
            local old = container:FindFirstChild(guiName)
            if old then old:Destroy() end
        end
    end
    local gui = create("ScreenGui", {
        Name = "MacroHubUI", ResetOnSpawn = false, IgnoreGuiInset = false,
        DisplayOrder = 999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    local parentedToCore = pcall(function()
        gui.Parent = coreGui
    end)
    if not parentedToCore then
        gui.Parent = playerGui
    end
    -- Floating icon uses the full viewport; the main UI keeps its safe inset.
    local floatingGui = create("ScreenGui", {
        Name = "MacroHubFloatingUI", ResetOnSpawn = false, IgnoreGuiInset = true,
        DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    floatingGui.Parent = gui.Parent
    local main = round(create("Frame", {
        Name = "Main", AnchorPoint = Vector2.new(.5, .5),
        Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(width, height),
        BorderSizePixel = 0, ClipsDescendants = true
    }, gui), 14)
    themed(main, "BackgroundColor3", "Background")
    makeStroke(main)
    local scale = create("UIScale", {Scale = 1}, main)
    local function safeViewportSize()
        local camera = workspace.CurrentCamera
        local view = camera and camera.ViewportSize or Vector2.new(900, 600)
        local insetTop, insetBottom = game:GetService("GuiService"):GetGuiInset()
        return Vector2.new(
            math.max(1, view.X - insetTop.X - insetBottom.X),
            math.max(1, view.Y - insetTop.Y - insetBottom.Y)
        )
    end
    local function fitScale()
        if maximized then return end
        local view = safeViewportSize()
        scale.Scale = math.min(1, (view.X - 22) / width, (view.Y - 22) / height)
    end
    fitScale()
    listen(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fitScale)
    listen(gui:GetPropertyChangedSignal("AbsoluteSize"), fitScale)
    local top = create("Frame", {
        Name = "TitleBar", Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1
    }, main)
    local topLine = create("Frame", {
        Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0
    }, top)
    themed(topLine, "BackgroundColor3", "Stroke")
    local logo = create("ImageLabel", {Name = "Logo", Image = "rbxassetid://" .. (selectedTheme == "Dark" and "76956733094432" or "95122283075110"), BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(40, 40), ScaleType = Enum.ScaleType.Fit}, top)
    local title = makeText(top, name, 20, true)
    if name == "Macro Hub" then
        title.Text = 'Macro <font color="#00D7C7">Hub</font>'
    end
    title.Position, title.Size = UDim2.fromOffset(60, 16), UDim2.fromOffset(124, 26)
    local badges = {Plan = "Premium", Expiry = "Permanent"}
    local badgeHolder = create("Frame", {
        Name = "MembershipBadges", BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(193, 17), Size = UDim2.new(1, -385, 0, 24)
    }, top)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 7)
    }, badgeHolder)
    local function makeBadge(order)
        local frame = round(create("Frame", {
            Name = "Badge" .. tostring(order), LayoutOrder = order,
            Size = UDim2.fromOffset(order == 1 and 78 or 108, 23),
            BackgroundTransparency = .86, BorderSizePixel = 0
        }, badgeHolder), 11)
        local border = create("UIStroke", {Thickness = 1, Transparency = .52}, frame)
        local lbl = makeText(frame, "", 11, true)
        lbl.TextXAlignment, lbl.TextYAlignment = Enum.TextXAlignment.Center, Enum.TextYAlignment.Center
        lbl.Position, lbl.Size = UDim2.new(), UDim2.fromScale(1, 1)
        return frame, border, lbl
    end
    local badge1, badgeBorder1, badgeText1 = makeBadge(1)
    local badge2, badgeBorder2, badgeText2 = makeBadge(2)
    local function badgeColor(plan, first)
        local primary = first and plan == "Premium"
        if first then
            if tostring(plan):lower() == "booster" then
                return selectedTheme == "Light" and Color3.fromRGB(108, 47, 172) or Color3.fromRGB(196, 145, 255)
            end
            if primary then return selectedTheme == "Light" and Color3.fromRGB(154, 90, 0) or Color3.fromRGB(255, 196, 80) end
            return selectedTheme == "Light" and Color3.fromRGB(38, 95, 174) or Color3.fromRGB(123, 185, 255)
        end
        if tostring(plan):lower():find("permanent", 1, true) then
            return selectedTheme == "Light" and Color3.fromRGB(15, 121, 75) or Color3.fromRGB(77, 225, 147)
        end
        return selectedTheme == "Light" and Color3.fromRGB(185, 39, 55) or Color3.fromRGB(255, 105, 120)
    end
    refreshBadges = function()
        for i, data in ipairs({
            {badge1, badgeBorder1, badgeText1, tostring(badges.Plan or "Standard")},
            {badge2, badgeBorder2, badgeText2, tostring(badges.Expiry or "Permanent")}
        }) do
            local frame, stroke, lbl, value = data[1], data[2], data[3], data[4]
            local color = badgeColor(i == 1 and badges.Plan or value, i == 1)
            local labelWidth = math.max(i == 1 and 78 or 88, math.min(i == 1 and 90 or 170, #value * 6.1 + 25))
            frame.Size = UDim2.fromOffset(labelWidth, 23)
            frame.BackgroundColor3, stroke.Color, lbl.TextColor3 = color, color, color
            lbl.Text = value
        end
    end
    refreshBadges()
    local controls = create("Frame", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, .5),
        Position = UDim2.new(1, -12, .5, 0), Size = UDim2.fromOffset(148, 32)
    }, top)
    local function titleButton(nameIcon, index, callback)
        local b = round(create("TextButton", {
            Name = nameIcon, Text = "", AutoButtonColor = false, BorderSizePixel = 0,
            BackgroundTransparency = 1, Position = UDim2.fromOffset((index - 1) * 37, 0),
            Size = UDim2.fromOffset(32, 32)
        }, controls), 7)
        local img = makeIcon(b, nameIcon, UDim2.fromOffset(8, 8), 16)
        themed(b, "BackgroundColor3", "Hover")
        listen(b.MouseEnter, function() if alive then animate(b, .12, {BackgroundTransparency = 0}) end end)
        listen(b.MouseLeave, function() animate(b, .12, {BackgroundTransparency = 1}) end)
        listen(b.MouseButton1Click, callback)
        return img
    end
    local buttonTheme
    local floating
    local themeSignal = create("BindableEvent", {Name = "ThemeChanged"}, gui)
    local window
    local function setTheme(mode)
        selectedTheme = mode == "Light" and "Light" or "Dark"
        palette = Palettes[selectedTheme]
        for _, entry in ipairs(registered) do
            local obj, prop, key = entry[1], entry[2], entry[3]
            if obj and obj.Parent then animate(obj, .23, {[prop] = palette[key]}) end
        end
        for _, tab in ipairs(tabs) do
            animate(tab.NavButton, .23, {BackgroundColor3 = tab == selected and palette.Hover or palette.Surface})
            animate(tab.NavText, .23, {TextColor3 = tab == selected and palette.Text or palette.Sub})
            animate(tab.ButtonIcon, .23, {ImageColor3 = tab == selected and palette.Accent or palette.Sub})
        end
        if window then window.Theme = selectedTheme end
        if refreshStatusHeader then refreshStatusHeader() end
        if refreshBadges then refreshBadges() end
        if refreshProfileStats then refreshProfileStats() end
        themeSignal:Fire(selectedTheme)
        if buttonTheme then buttonTheme.Image = iconId(selectedTheme == "Dark" and "moon" or "sun") end
        if logo then logo.Image = "rbxassetid://" .. (selectedTheme == "Dark" and "76956733094432" or "95122283075110") end
        if floating then floating.Image = "rbxassetid://" .. (selectedTheme == "Dark" and "76956733094432" or "95122283075110") end
    end
    buttonTheme = titleButton("moon", 1, function()
        setTheme(selectedTheme == "Dark" and "Light" or "Dark")
    end)
    window = {Minimized = false, Theme = selectedTheme, ThemeChanged = themeSignal.Event, Instance = gui}
    function window:SetBadges(options)
        if type(options) ~= "table" then return end
        local plan = tostring(options.Plan or options.Tier or badges.Plan)
        badges.Plan = plan:lower() == "booster" and "Booster" or plan
        badges.Expiry = tostring(options.Expiry or options.Duration or badges.Expiry)
        refreshBadges()
    end
    function window:SetProfileStats(values)
        if type(values) ~= "table" then return end
        for _, key in ipairs({"Level", "Coins", "Gems", "Wins", "Losses"}) do
            if tonumber(values[key]) then profileStats[key] = tonumber(values[key]) end
        end
        if refreshProfileStats then refreshProfileStats() end
    end
    function window:SetProfileStatus(value)
        globalStatus = tostring(value or "Idle"):gsub("^Status:%s*", "")
        if globalStatus == "" then globalStatus = "Idle" end
        if refreshStatusHeader then refreshStatusHeader() end
    end
    function window:Minimize()
        minimized = not minimized
        self.Minimized = minimized
        main.Visible = not minimized
        if floating then
            floating.Visible = minimized
        end
    end
    titleButton("minus", 2, function() window:Minimize() end)
    titleButton("square", 3, function()
        maximized = not maximized
        if maximized then
            oldSize = main.Size
            scale.Scale = 1
            local view = safeViewportSize()
            animate(main, .22, {Size = UDim2.fromOffset(view.X - 24, view.Y - 24)})
        else
            animate(main, .22, {Size = oldSize or UDim2.fromOffset(width, height)})
            fitScale()
        end
    end)
    titleButton("x", 4, function() window:Destroy() end)
    local HEX_W_SCALE = 0.6667
    local HEX_H_SCALE = 0.7333
    floating = create("ImageLabel", {
        Name = "FloatingIcon", AnchorPoint = Vector2.new(.5, .5),
        Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(floatingSize, floatingSize),
        BackgroundTransparency = 1, Image = "rbxassetid://" .. (selectedTheme == "Dark" and "76956733094432" or "95122283075110"),
        ScaleType = Enum.ScaleType.Fit, Visible = false, Active = false, ZIndex = 50
    }, floatingGui)
    local function inHexagon(screenPos)
        local center = floating.AbsolutePosition + floating.AbsoluteSize * 0.5
        local hx = (floating.AbsoluteSize.X * 0.5) * HEX_W_SCALE
        local hy = (floating.AbsoluteSize.Y * 0.5) * HEX_H_SCALE
        local dx = math.abs(screenPos.X - center.X)
        local dy = math.abs(screenPos.Y - center.Y)
        return dx <= hx and ((dx / hx) * 0.5 + (dy / hy)) <= 1
    end
    local moved = false
    local floatingStart, floatPosition, floatInput
    listen(floating.InputBegan, function(i)
        if not floating.Visible then return end
        if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
        if not inHexagon(i.Position) then return end
        floatingStart, floatPosition, floatInput, moved = i.Position, floating.Position, i, false
    end)
    listen(UserInputService.InputChanged, function(i)
        if not floatingStart then return end
        if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = i.Position - floatingStart
        if delta.Magnitude > 5 then moved = true end
        local view = floatingGui.AbsoluteSize
        -- Clamp to the visible hexagon, not the ImageLabel's transparent square.
        local halfX = floating.AbsoluteSize.X * 0.5 * HEX_W_SCALE + 4
        local halfY = floating.AbsoluteSize.Y * 0.5 * HEX_H_SCALE + 4
        floating.Position = UDim2.fromOffset(
            math.clamp(view.X * floatPosition.X.Scale + floatPosition.X.Offset + delta.X, halfX, math.max(halfX, view.X - halfX)),
            math.clamp(view.Y * floatPosition.Y.Scale + floatPosition.Y.Offset + delta.Y, halfY, math.max(halfY, view.Y - halfY))
        )
    end)
    listen(UserInputService.InputEnded, function(i)
        if floatingStart and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            local wasMoved = moved
            floatingStart, floatInput, moved = nil, nil, false
            if not wasMoved then window:Minimize() end
        end
    end)
    local topStart, posStart
    listen(top.InputBegan, function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            topStart, posStart = i.Position, main.Position
        end
    end)
    listen(UserInputService.InputChanged, function(i)
        if topStart and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = (i.Position - topStart) / scale.Scale
            main.Position = UDim2.new(posStart.X.Scale, posStart.X.Offset + d.X, posStart.Y.Scale, posStart.Y.Offset + d.Y)
        end
    end)
    listen(UserInputService.InputEnded, function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then topStart = nil end
    end)
    local sidebar = create("ScrollingFrame", {
        Name = "Sidebar", BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 68), Size = UDim2.new(0, 176, 1, -80),
        ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y
    }, main)
    create("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6)}, sidebar)

    -- Global search for tabs and standard settings in this window.
    local searchEntries = {}
    local searchFocuses = {}
    local searchHolder = round(create("Frame", {
        Name = "TabSearch", Position = UDim2.fromOffset(12, 68),
        Size = UDim2.fromOffset(176, 36), BorderSizePixel = 0
    }, main), 8)
    themed(searchHolder, "BackgroundColor3", "Input")
    makeStroke(searchHolder)

    local searchInput = create("TextBox", {
        Name = "SearchBox", Text = "", PlaceholderText = "Search settings...",
        ClearTextOnFocus = false, Font = Enum.Font.Gotham,
        TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -36, 1, 0)
    }, searchHolder)
    themed(searchInput, "TextColor3", "Text")
    themed(searchInput, "PlaceholderColor3", "Sub")

    local searchClear = create("TextButton", {
        Name = "ClearSearch", Text = "×", Font = Enum.Font.GothamBold,
        TextSize = 18, AutoButtonColor = false,
        BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.new(1, -29, 0, 0), Size = UDim2.fromOffset(25, 36),
        Visible = false
    }, searchHolder)
    themed(searchClear, "TextColor3", "Sub")
    listen(searchClear.MouseButton1Click, function() searchInput.Text = "" end)

    local searchResults = create("ScrollingFrame", {
        Name = "SearchResults", BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 110), Size = UDim2.new(0, 176, 1, -122),
        ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false
    }, main)
    themed(searchResults, "ScrollBarImageColor3", "Accent")
    create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5)
    }, searchResults)

    sidebar.Position = UDim2.fromOffset(12, 110)
    sidebar.Size = UDim2.new(0, 176, 1, -122)

    local function searchText(value)
        return tostring(value or ""):lower():match("^%s*(.-)%s*$") or ""
    end

    local function focusSearchEntry(entry)
        searchInput.Text = ""
        window:SelectTab(entry.Tab)
        if not entry.Frame or not entry.Frame.Parent then return end
        task.defer(function()
            task.wait()
            if not alive or not entry.Frame.Parent or not entry.Tab.Page.Parent then return end
            local page = entry.Tab.Page
            local y = entry.Frame.AbsolutePosition.Y - page.AbsolutePosition.Y
                + page.CanvasPosition.Y - 20
            local maxY = math.max(0, page.AbsoluteCanvasSize.Y - page.AbsoluteSize.Y)
            page.CanvasPosition = Vector2.new(0, math.clamp(y, 0, maxY))

            local frame = entry.Frame
            local focus = searchFocuses[frame]
            if not focus then
                local stroke = frame:FindFirstChildOfClass("UIStroke")
                local created = stroke == nil
                if created then
                    stroke = create("UIStroke", {
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }, frame)
                end
                focus = {
                    Stroke = stroke, Created = created, Token = 0,
                    Color = stroke.Color, Thickness = stroke.Thickness,
                    Transparency = stroke.Transparency
                }
                searchFocuses[frame] = focus
            end
            focus.Token += 1
            local token = focus.Token
            if focus.Stroke.Parent then
                focus.Stroke.Color = palette.Accent
                focus.Stroke.Thickness = 2
                focus.Stroke.Transparency = 0
            end
            task.delay(1.6, function()
                if searchFocuses[frame] ~= focus or focus.Token ~= token then return end
                searchFocuses[frame] = nil
                if focus.Stroke and focus.Stroke.Parent then
                    if focus.Created then
                        focus.Stroke:Destroy()
                    else
                        focus.Stroke.Color = palette.Stroke
                        focus.Stroke.Thickness = focus.Thickness
                        focus.Stroke.Transparency = focus.Transparency
                    end
                end
            end)
        end)
    end

    local function renderSearchResults()
        local query = searchText(searchInput.Text)
        local searching = query ~= ""
        searchClear.Visible = searching
        sidebar.Visible = not searching
        searchResults.Visible = searching
        for _, child in ipairs(searchResults:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        searchResults.CanvasPosition = Vector2.new(0, 0)
        if not searching then return end

        local resultsCount = 0
        local maxResults = 75
        local function addResult(title, detail, entry)
            if resultsCount >= maxResults then return end
            resultsCount += 1
            local result = round(create("TextButton", {
                Name = "SearchResult", Text = "", AutoButtonColor = false,
                BackgroundColor3 = palette.Surface, BackgroundTransparency = .1,
                BorderSizePixel = 0, Size = UDim2.new(1, -4, 0, 48),
                LayoutOrder = resultsCount
            }, searchResults), 8)
            create("TextLabel", {
                Text = title, Font = Enum.Font.GothamBold, TextSize = 12,
                TextColor3 = palette.Text, BackgroundTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Position = UDim2.fromOffset(9, 6), Size = UDim2.new(1, -18, 0, 18)
            }, result)
            create("TextLabel", {
                Text = detail, Font = Enum.Font.Gotham, TextSize = 10,
                TextColor3 = palette.Sub, BackgroundTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Position = UDim2.fromOffset(9, 25), Size = UDim2.new(1, -18, 0, 15)
            }, result)
            result.MouseButton1Click:Connect(function() focusSearchEntry(entry) end)
        end

        for _, tab in ipairs(tabs) do
            if searchText(tab.Title):find(query, 1, true) then
                addResult(tab.Title, "Tab", {Tab = tab})
            end
        end
        for _, entry in ipairs(searchEntries) do
            if entry.Frame and entry.Frame.Parent then
                local name = entry.Title
                if entry.TitleLabel and entry.TitleLabel.Parent then
                    name = entry.TitleLabel.Text
                end
                if searchText(name):find(query, 1, true) then
                    addResult(tostring(name), entry.Tab.Title .. " · " .. entry.Kind, entry)
                end
            end
        end
        if resultsCount == 0 then
            create("TextLabel", {
                Name = "NoSearchMatches", Text = "No matching settings",
                TextColor3 = palette.Sub, Font = Enum.Font.Gotham,
                TextSize = 12, BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 0, 38),
                TextWrapped = true, LayoutOrder = 1
            }, searchResults)
        end
    end

    local function registerSearchEntry(tab, kind, options, frame)
        if not frame then return end
        local title
        if type(options) == "table" then
            title = options.Title or options.Name or options.Text
        else
            title = options
        end
        title = tostring(title or "")
        if title == "" then return end
        local titleLabel = frame:FindFirstChild("TitleLabel", true)
            or frame:FindFirstChildWhichIsA("TextLabel", true)
        searchEntries[#searchEntries + 1] = {
            Tab = tab, Kind = kind, Title = title,
            TitleLabel = titleLabel, Frame = frame
        }
        if searchInput.Text ~= "" then renderSearchResults() end
    end
    listen(searchInput:GetPropertyChangedSignal("Text"), renderSearchResults)
    listen(themeSignal.Event, function()
        if searchInput.Text ~= "" then renderSearchResults() end
    end)
    local content = create("Frame", {
        Name = "Content", Position = UDim2.fromOffset(202, 66),
        Size = UDim2.new(1, -216, 1, -77), BackgroundTransparency = 1
    }, main)
    local tabDisplay = makeText(content, "Profile/Desc", 23, true)
    tabDisplay.Name = "TabDisplay"
    tabDisplay.Position = UDim2.fromOffset(0, 0)
    tabDisplay.Size = UDim2.new(1, -8, 0, 28)
    tabDisplay.TextYAlignment = Enum.TextYAlignment.Center
    tabDisplay.TextWrapped = false
    tabDisplay.TextTruncate = Enum.TextTruncate.AtEnd
    window.TabDisplay = tabDisplay
    local statusDisplay = create("TextLabel", {
        Name = "GlobalStatus", Text = "● Idle",
        BackgroundTransparency = 1, BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = palette.Sub,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true, TextTruncate = Enum.TextTruncate.None, RichText = false,
        Position = UDim2.fromOffset(0, 33), Size = UDim2.new(1, -10, 0, 18)
    }, content)
    local pages = create("Frame", {
        Position = UDim2.fromOffset(0, 61), Size = UDim2.new(1, 0, 1, -61),
        BackgroundTransparency = 1
    }, content)
    local textService = game:GetService("TextService")
    local function resizeStatusArea()
        local width = math.max(120, statusDisplay.AbsoluteSize.X)
        local size = textService:GetTextSize(
            statusDisplay.Text, statusDisplay.TextSize, statusDisplay.Font, Vector2.new(width, 10000)
        )
        local height = math.max(18, math.ceil(size.Y) + 3)
        statusDisplay.Size = UDim2.new(1, -10, 0, height)
        local inset = 33 + height + 10
        pages.Position = UDim2.fromOffset(0, inset)
        pages.Size = UDim2.new(1, 0, 1, -inset)
    end
    refreshStatusHeader = function()
        if not selected then return end
        if tabDisplay.Text ~= selected.Title then tabDisplay.Text = selected.Title end
        local status = tostring(globalStatus or "Idle")
        local normalized = status:lower()
        normalized = normalized:gsub("server[%s%-]+hop", "serverhop")
        if normalized:find("error", 1, true) or normalized:find("failed", 1, true)
            or normalized:find("not owned", 1, true)
            or normalized:find("required", 1, true)
            or normalized:find("missing", 1, true) then
            statusDisplay.TextColor3 = selectedTheme == "Light" and Color3.fromRGB(177, 43, 67) or Color3.fromRGB(251, 113, 133)
        elseif normalized:find("waiting", 1, true) or normalized:find("loading", 1, true)
            or normalized:find("serverhop", 1, true) then
            statusDisplay.TextColor3 = selectedTheme == "Light" and Color3.fromRGB(146, 94, 12) or Color3.fromRGB(251, 191, 36)
        elseif normalized:find("^running") or normalized:find("^recording") then
            statusDisplay.TextColor3 = selectedTheme == "Light" and Color3.fromRGB(19, 130, 77) or Color3.fromRGB(74, 222, 128)
        else
            statusDisplay.TextColor3 = palette.Sub
        end
        statusDisplay.Text = "● " .. status
        resizeStatusArea()
    end
    function window:SetTabDisplayMultiline(value)
        tabDisplay.TextWrapped = value == true
        tabDisplay.TextTruncate = value and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd
    end
    listen(content:GetPropertyChangedSignal("AbsoluteSize"), resizeStatusArea)
    local toastFrame = create("Frame", {
        Name = "Toasts", AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -15, 1, -15), Size = UDim2.fromOffset(300, 350),
        BackgroundTransparency = 1, ZIndex = 60
    }, gui)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical, VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 6)
    }, toastFrame)
    function window:Notify(options)
        options = options or {}
        local box = round(create("Frame", {
            Size = UDim2.new(1, 0, 0, 65), BackgroundTransparency = .03, BorderSizePixel = 0
        }, toastFrame), 10)
        themed(box, "BackgroundColor3", "Surface")
        makeStroke(box)
        local heading = makeText(box, options.Title or "Macro Hub", 14, true, "Accent")
        heading.Position, heading.Size = UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 18)
        local desc = makeText(box, options.Content or options.Description or "", 12, false, "Sub")
        desc.Position, desc.Size = UDim2.fromOffset(12, 29), UDim2.new(1, -24, 0, 28)
        desc.TextWrapped, desc.TextTruncate = true, Enum.TextTruncate.None
        task.delay(tonumber(options.Duration) or 3, function()
            if box.Parent then
                animate(box, .2, {BackgroundTransparency = 1})
                task.delay(.22, function() if box.Parent then box:Destroy() end end)
            end
        end)
    end
    function window:SelectTab(which)
        local t = type(which) == "number" and tabs[which] or which
        if not t or not t.Page then return end
        selected = t
        for _, tab in ipairs(tabs) do
            tab.Page.Visible = tab == t
            animate(tab.NavButton, .15, {BackgroundTransparency = tab == t and 0 or .2, BackgroundColor3 = tab == t and palette.Hover or palette.Surface})
            animate(tab.NavText, .15, {TextColor3 = tab == t and palette.Text or palette.Sub})
            animate(tab.Bar, .15, {BackgroundTransparency = tab == t and 0 or 1})
            animate(tab.ButtonIcon, .15, {ImageColor3 = tab == t and palette.Accent or palette.Sub})
        end
        refreshStatusHeader()
    end
    function window:SetTheme(mode)
        setTheme(mode)
        self.Theme = selectedTheme
    end
    function window:Destroy()
        if not alive then return end
        alive = false
        for _, c in ipairs(connections) do c:Disconnect() end
        if gui then gui:Destroy() end
        if floatingGui then floatingGui:Destroy() end
    end
    listen(UserInputService.InputBegan, function(i, processed)
        if processed then return end
        if i.KeyCode == keybind then
            window:Minimize()
        end
    end)
    local Tab = {}
    Tab.__index = Tab
    function window:Tab(options)
        options = type(options) == "table" and options or {Title = options}
        local tabName = tostring(options.Title or "Tab")
        local nav = round(create("TextButton", {
            Name = tabName, Text = "", AutoButtonColor = false, BackgroundTransparency = .34,
            BorderSizePixel = 0, Size = UDim2.new(1, -4, 0, 42), LayoutOrder = #tabs + 1
        }, sidebar), 9)
        themed(nav, "BackgroundColor3", "Surface")
        local navIcon = makeIcon(nav, options.Icon or "layout-dashboard", UDim2.fromOffset(12, 12), 18)
        local navText = makeText(nav, tabName, 13, true, "Sub")
        navText.Position, navText.Size = UDim2.fromOffset(40, 0), UDim2.new(1, -48, 1, 0)
        local bar = round(create("Frame", {
            Position = UDim2.fromOffset(0, 9), Size = UDim2.fromOffset(3, 24),
            BorderSizePixel = 0, BackgroundTransparency = 1
        }, nav), 2)
        themed(bar, "BackgroundColor3", "Accent")
        local page = create("ScrollingFrame", {
            Name = tabName, Size = UDim2.fromScale(1, 1), Visible = false,
            BorderSizePixel = 0, BackgroundTransparency = 1,
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.Y
        }, pages)
        themed(page, "ScrollBarImageColor3", "Accent")
        local inner = create("Frame", {
            Position = UDim2.fromOffset(4, 2),
            Size = UDim2.new(1, -18, 0, 0), BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y
        }, page)
        create("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 9)}, inner)
        local tab = setmetatable({
            Title = tabName, NavButton = nav, NavText = navText, ButtonIcon = navIcon,
            Bar = bar, Page = page, Container = inner, Count = 0, Status = ""
        }, Tab)
        tabs[#tabs + 1] = tab
        listen(nav.MouseButton1Click, function() window:SelectTab(tab) end)
        if #tabs == 1 then window:SelectTab(tab) end
        return tab
    end
    function Tab:_append(frame)
        self.Count += 1
        frame.LayoutOrder = self.Count
        frame.Parent = self.Container
        return frame
    end
    function Tab:_card(height)
        local frame = round(create("Frame", {
            Size = UDim2.new(1, 0, 0, height or 58), BorderSizePixel = 0
        }), 10)
        themed(frame, "BackgroundColor3", "Surface")
        makeStroke(frame)
        return self:_append(frame)
    end
    function Tab:SetStatus(value)
        self.Status = tostring(value or "Idle")
        window:SetProfileStatus(self.Status)
    end
    function Tab:Section(options)
        local title = tostring(type(options) == "table" and options.Title or options or "")
        local row = self:_append(create("Frame", {
            Size = UDim2.new(1, 0, 0, 33), BackgroundTransparency = 1
        }))
        local text = makeText(row, title, 16, true, "Text")
        text.TextXAlignment = Enum.TextXAlignment.Left
        text.TextYAlignment = Enum.TextYAlignment.Center
        text.Position, text.Size = UDim2.fromOffset(5, 0), UDim2.new(1, -10, 1, 0)
        return {Instance = {Frame = row}}
    end
    local function headings(parent, options, right)
        local titleText = options.Title or options.Name or ""
        local hasDesc = options.Desc ~= nil and tostring(options.Desc):match("%S") ~= nil
        local title = makeText(parent, titleText, 14, true)
        title.Position = hasDesc and UDim2.fromOffset(14, 8) or UDim2.new(0, 14, .5, -10)
        title.Size = UDim2.new(1, -(right or 30), 0, 20)
        local desc
        if hasDesc then
            desc = makeText(parent, options.Desc, 11, false, "Sub")
            desc.Position, desc.Size = UDim2.fromOffset(14, 29), UDim2.new(1, -(right or 30), 0, 20)
            desc.TextWrapped = true
            desc.TextTruncate = Enum.TextTruncate.None
            desc.TextYAlignment = Enum.TextYAlignment.Top
        end
        return title, desc
    end
    local textMeasure = game:GetService("TextService")
    local function fitCardContent(card, title, desc, minimum)
        title.TextWrapped = true
        title.TextTruncate = Enum.TextTruncate.None
        local priorWidth
        local function refresh()
            if not card.Parent then return end
            local titleWidth = math.max(80, title.AbsoluteSize.X)
            local titleHeight = math.max(20, textMeasure:GetTextSize(
                title.Text, title.TextSize, title.Font, Vector2.new(titleWidth, 1000)
            ).Y)
            title.Size = UDim2.new(title.Size.X.Scale, title.Size.X.Offset, 0, titleHeight)
            local desired = math.max(minimum or 58, titleHeight + 24)
            if desc then
                local descriptionWidth = math.max(80, desc.AbsoluteSize.X)
                local descriptionHeight = math.max(16, textMeasure:GetTextSize(
                    desc.Text, desc.TextSize, desc.Font, Vector2.new(descriptionWidth, 1000)
                ).Y)
                title.Position = UDim2.fromOffset(14, 9)
                desc.Position = UDim2.fromOffset(14, 9 + titleHeight + 5)
                desc.Size = UDim2.new(desc.Size.X.Scale, desc.Size.X.Offset, 0, descriptionHeight)
                desired = math.max(minimum or 58, 9 + titleHeight + 5 + descriptionHeight + 14)
            else
                title.Position = UDim2.new(0, 14, .5, -titleHeight / 2)
            end
            if card.Size.Y.Offset ~= desired then
                card.Size = UDim2.new(1, 0, 0, desired)
            end
        end
        listen(title:GetPropertyChangedSignal("Text"), refresh)
        if desc then listen(desc:GetPropertyChangedSignal("Text"), refresh) end
        listen(card:GetPropertyChangedSignal("AbsoluteSize"), function()
            local width = card.AbsoluteSize.X
            if width ~= priorWidth then
                priorWidth = width
                refresh()
            end
        end)
        task.defer(refresh)
        return refresh
    end
    function Tab:Profile(options)
        options = options or {}
        local frame = self:_card(136)
        frame.Name = "ProfileCard"
        local avatar = round(create("ImageLabel", {
            Name = "Avatar", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(15, 14), Size = UDim2.fromOffset(64, 64),
            ScaleType = Enum.ScaleType.Crop
        }, frame), 32)
        local avStroke = create("UIStroke", {Thickness = 2}, avatar)
        themed(avStroke, "Color", "Accent")
        task.spawn(function()
            local ok, image = pcall(function()
                return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
            end)
            if ok and avatar.Parent then avatar.Image = image end
        end)
        local displayName = makeText(frame, player.DisplayName or player.Name, 17, true)
        displayName.RichText = false
        displayName.Position, displayName.Size = UDim2.fromOffset(93, 14), UDim2.new(1, -110, 0, 23)
        displayName.TextYAlignment = Enum.TextYAlignment.Center
        local recordRow = create("Frame", {
            Name = "RecordStatsRow", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(93, 45), Size = UDim2.new(1, -109, 0, 33)
        }, frame)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }, recordRow)
        local statRow = create("Frame", {
            Name = "StatsRow", BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 90),
            Size = UDim2.new(1, -32, 0, 34)
        }, frame)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }, statRow)
        local statLabels = {}
        local rows = {
            {Frame = recordRow, Keys = {"Wins", "Losses", "WinRatio"}},
            {Frame = statRow, Keys = {"Level", "Coins", "Gems"}}
        }
        for _, row in ipairs(rows) do
            for i, key in ipairs(row.Keys) do
                local cell = round(create("Frame", {
                    Name = key .. "Chip", LayoutOrder = i, BackgroundTransparency = 0,
                    Size = UDim2.new(1/3, -6, 1, 0), BorderSizePixel = 0
                }, row.Frame), 9)
                themed(cell, "BackgroundColor3", "Input")
                makeStroke(cell)
                local lbl = makeText(cell, "", 12, false, "Text")
                lbl.TextXAlignment, lbl.TextYAlignment = Enum.TextXAlignment.Center, Enum.TextYAlignment.Center
                lbl.Size = UDim2.fromScale(1, 1)
                if row.Frame == recordRow then
                    lbl.TextScaled = true
                    create("UITextSizeConstraint", {MinTextSize = 9, MaxTextSize = 12}, lbl)
                end
                statLabels[key] = lbl
            end
        end
        local function comma(n)
            local value = tostring(math.floor(tonumber(n) or 0))
            while true do
                local nextValue, nrep = value:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
                value = nextValue
                if nrep == 0 then break end
            end
            return value
        end
        refreshProfileStats = function()
            local colors = selectedTheme == "Light"
                and {Level = "#166DBB", Coins = "#956400", Gems = "#7D49BE"}
                or {Level = "#38BDF8", Coins = "#FACC15", Gems = "#C084FC"}
            colors.Wins, colors.Losses, colors.WinRatio = "#4ADE80", "#F87171", "#FFFFFF"
            local names = {Wins = "Win", Losses = "Lose", WinRatio = "Win Ratio"}
            for key, lbl in pairs(statLabels) do
                local value
                if key == "WinRatio" then
                    value = string.format("%.2f", profileStats.Wins / math.max(profileStats.Losses, 1))
                else
                    value = comma(profileStats[key])
                end
                lbl.Text = (names[key] or key) .. '  <font color="' .. colors[key] .. '"><b>' .. value .. '</b></font>'
            end
        end
        profileView = {Frame = frame, Avatar = avatar, Stats = statLabels}
        refreshProfileStats()
        return profileView
    end
    function Tab:Banner(options)
        local text = type(options) == "table" and (options.Title or options.Text or "") or tostring(options or "")
        local frame = round(create("Frame", {
            Name = "NoticeBanner", BorderSizePixel = 0,
            BackgroundTransparency = 0, Size = UDim2.new(1, 0, 0, 48)
        }), 10)
        local border = create("UIStroke", {Thickness = 1, Transparency = .25}, frame)
        local msg = makeText(frame, text, 13, true)
        msg.TextXAlignment, msg.TextYAlignment = Enum.TextXAlignment.Center, Enum.TextYAlignment.Center
        msg.TextWrapped = true
        msg.TextTruncate = Enum.TextTruncate.None
        msg.Position, msg.Size = UDim2.fromOffset(8, 0), UDim2.new(1, -16, 1, 0)
        local function render()
            frame.BackgroundColor3 = selectedTheme == "Light"
                and Color3.fromRGB(229, 241, 255)
                or Color3.fromRGB(12, 25, 49)
            border.Color = selectedTheme == "Light"
                and Color3.fromRGB(86, 151, 226)
                or Color3.fromRGB(51, 116, 197)
            msg.TextColor3 = selectedTheme == "Light"
                and Color3.fromRGB(24, 94, 174)
                or Color3.fromRGB(138, 202, 255)
        end
        listen(themeSignal.Event, render)
        render()
        return {Instance = {Frame = self:_append(frame)}}
    end
    function Tab:Label(options)
        options = options or {}
        local text = tostring(options.Desc or options.Content or "")
        local frame = self:_card(text ~= "" and 66 or 46)
        local title = makeText(frame, options.Title or options.Name or "", 14, true)
        title.Name = "TitleLabel"
        title.Position = UDim2.fromOffset(14, text ~= "" and 8 or 13)
        title.Size = UDim2.new(1, -28, 0, 21)
        local holder = create("Frame", {
            Name = "LabelHolder", BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = UDim2.fromOffset(14, 32), Size = UDim2.new(1, -28, 0, 27)
        }, frame)
        local desc = makeText(holder, text, 12, false, "Sub")
        desc.Name = "DescLabel"
        desc.Position = UDim2.fromOffset(0, 0)
        desc.Size = UDim2.new(1, 0, 0, 0)
        desc.AutomaticSize = Enum.AutomaticSize.Y
        desc.TextWrapped = true
        desc.TextTruncate = Enum.TextTruncate.None
        desc.Visible = text ~= ""
        local handle = {Instance = {Frame = frame, LabelHolder = holder, DescLabel = desc, TitleLabel = title}}
        local function resize()
            if not frame.Parent then return end
            local contentsHeight = desc.Visible and math.max(22, desc.TextBounds.Y + 4) or 0
            for _, child in ipairs(holder:GetChildren()) do
                if child:IsA("GuiObject") and child ~= desc and child.Visible then
                    contentsHeight = math.max(contentsHeight, child.Position.Y.Offset + child.Size.Y.Offset)
                end
            end
            holder.Size = UDim2.new(1, -28, 0, contentsHeight)
            frame.Size = UDim2.new(1, 0, 0, math.max(46, 44 + contentsHeight))
        end
        function handle:SetTitle(value)
            title.Text = tostring(value or "")
        end
        function handle:SetDesc(value)
            desc.Text = tostring(value or "")
            desc.Visible = desc.Text ~= ""
            task.defer(resize)
        end
        function handle:SetText(value) self:SetDesc(value) end
        listen(holder.ChildAdded, function() task.defer(resize) end)
        listen(holder.ChildRemoved, function() task.defer(resize) end)
        listen(desc:GetPropertyChangedSignal("Visible"), function() task.defer(resize) end)
        listen(desc:GetPropertyChangedSignal("TextBounds"), function() task.defer(resize) end)
        task.defer(resize)
        return handle
    end
    function Tab:Button(options)
        options = options or {}
        local frame = self:_card(62)
        local title, desc = headings(frame, options, 145)
        fitCardContent(frame, title, desc, 62)
        local actionLabel = options.Text or options.ButtonText
        if actionLabel == nil or tostring(actionLabel) == "" then
            local actionTitle = tostring(options.Title or options.Name or ""):lower()
            if actionTitle:find("join", 1, true) then
                actionLabel = "Join"
            elseif actionTitle:find("save", 1, true) then
                actionLabel = "Save"
            elseif actionTitle:find("send", 1, true) then
                actionLabel = "Send"
            elseif actionTitle:find("copy", 1, true) then
                actionLabel = "Copy"
            elseif actionTitle:find("start", 1, true) then
                actionLabel = "Start"
            elseif actionTitle:find("stop", 1, true) then
                actionLabel = "Stop"
            elseif actionTitle:find("buy", 1, true) then
                actionLabel = "View"
            else
                actionLabel = "Open"
            end
        end
        local button = round(create("TextButton", {
            Text = tostring(actionLabel), Font = Enum.Font.GothamBold,
            TextSize = 12, AutoButtonColor = false, TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromOffset(104, 32), AnchorPoint = Vector2.new(1, .5),
            Position = UDim2.new(1, -12, .5, 0), BorderSizePixel = 0
        }, frame), 8)
        themed(button, "BackgroundColor3", "Accent")
        listen(button.MouseButton1Click, function()
            if type(options.Callback) == "function" then task.spawn(options.Callback) end
        end)
        return {
            Instance = {Frame = frame},
            SetText = function(_, v) button.Text = tostring(v or "") end,
            SetTitle = function(_, v) title.Text = tostring(v or "") end,
            SetDesc = function(_, v) if desc then desc.Text = tostring(v or "") end end
        }
    end
    function Tab:Toggle(options)
        options = options or {}
        local frame = self:_card(58)
        local title, desc = headings(frame, options, 100)
        local refreshCard = fitCardContent(frame, title, desc, 58)
        local switch = round(create("Frame", {
            AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -14, .5, 0),
            Size = UDim2.fromOffset(46, 24), BorderSizePixel = 0
        }, frame), 12)
        themed(switch, "BackgroundColor3", "Off")
        local knob = round(create("Frame", {
            Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(18, 18),
            BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0
        }, switch), 9)
        local hit = create("TextButton", {
            Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)
        }, frame)
        local val, disabled = options.Value == true or options.Default == true, false
        local handle = {Instance = {Frame = frame}, Value = val}
        local function redraw()
            animate(switch, .16, {BackgroundColor3 = val and palette.Accent or palette.Off})
            animate(knob, .16, {Position = UDim2.fromOffset(val and 25 or 3, 3)})
            hit.Active = not disabled
            animate(frame, .16, {BackgroundTransparency = disabled and .35 or 0})
        end
        function handle:SetValue(value)
            val = value == true
            self.Value = val
            redraw()
        end
        function handle:SetDesc(text)
            if desc then
                desc.Text = tostring(text or "")
                refreshCard()
            end
        end
        function handle:SetDisabled(value)
            disabled = value == true
            redraw()
        end
        function handle:SetEnabled(value) self:SetDisabled(not value) end
        function handle:SetLocked(value) self:SetDisabled(value) end
        function handle:GetValue() return val end
        listen(hit.MouseButton1Click, function()
            if disabled then return end
            handle:SetValue(not val)
            if type(options.Callback) == "function" then task.spawn(options.Callback, val) end
        end)
        listen(hit.MouseEnter, function() if not disabled then animate(frame, .12, {BackgroundColor3 = palette.Hover}) end end)
        listen(hit.MouseLeave, function() animate(frame, .12, {BackgroundColor3 = palette.Surface}) end)
        redraw()
        if type(options.Callback) == "function" then
            task.defer(options.Callback, val)
        end
        return handle
    end
    function Tab:Dropdown(options)
        options = options or {}
        local choices = options.List or options.Options or {}
        local selectedValue = options.Value or options.Default or choices[1]
        local frame = self:_card(58)
        frame.ClipsDescendants = true
        local title, description = headings(frame, options, 205)
        -- Keep the heading pinned to the top when the dropdown expands.
        title.Position = description and UDim2.fromOffset(14, 8) or UDim2.fromOffset(14, 19)
        local selector = round(create("Frame", {
            Name = "DropdownSelector", AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 11), Size = UDim2.fromOffset(190, 36),
            BorderSizePixel = 0
        }, frame), 8)
        themed(selector, "BackgroundColor3", "Input")
        local selectorStroke = makeStroke(selector)
        local current = makeText(selector, tostring(selectedValue or ""), 12, true, "Text")
        current.TextXAlignment = Enum.TextXAlignment.Left
        current.Position, current.Size = UDim2.fromOffset(12, 8), UDim2.new(1, -46, 0, 20)
        local arrow = makeIcon(selector, "chevron-down", UDim2.new(1, -27, 0, 11), 15, "Accent")
        local hit = create("TextButton", {
            Text = "", BackgroundTransparency = 1, Position = UDim2.new(),
            Size = UDim2.new(1, 0, 0, 58)
        }, frame)
        listen(hit.MouseEnter, function() animate(selector, .14, {BackgroundColor3 = palette.Hover}) end)
        listen(hit.MouseLeave, function() animate(selector, .14, {BackgroundColor3 = palette.Input}) end)
        local optionList = create("ScrollingFrame", {
            Position = UDim2.fromOffset(8, 58), Size = UDim2.new(1, -16, 0, 0),
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
            ScrollingDirection = Enum.ScrollingDirection.Y
        }, frame)
        create("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, optionList)
        local open = false
        local handle = {Instance = {Frame = frame}, Value = selectedValue}
        local function sizeOpen()
            local count = math.min(#choices, 6)
            local h = count * 31 + (count > 0 and 10 or 0)
            animate(frame, .22, {Size = UDim2.new(1, 0, 0, open and 58 + h or 58)})
            optionList.Size = UDim2.new(1, -16, 0, h)
            arrow.Rotation = open and 180 or 0
            animate(selectorStroke, .2, {Color = open and palette.Accent or palette.Stroke})
        end
        function handle:SetValue(v)
            selectedValue = type(v) == "table" and v[1] or v
            self.Value = selectedValue
            current.Text = tostring(selectedValue or "")
        end
        function handle:SetDesc(v)
            if description then description.Text = tostring(v or "")
            else
                description = makeText(frame, v, 11, false, "Sub")
                description.Position, description.Size = UDim2.fromOffset(14, 30), UDim2.new(1, -190, 0, 19)
            end
        end
        function handle:Close()
            open = false
            sizeOpen()
        end
        function handle:Refresh(list)
            choices = list or {}
            for _, child in ipairs(optionList:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for i, option in ipairs(choices) do
                local b = round(create("TextButton", {
                    Text = tostring(option), Font = Enum.Font.GothamMedium, TextSize = 12,
                    BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = i,
                    BackgroundTransparency = .15, Size = UDim2.new(1, 0, 0, 28)
                }, optionList), 6)
                themed(b, "BackgroundColor3", "Hover")
                themed(b, "TextColor3", "Text")
                listen(b.MouseButton1Click, function()
                    handle:SetValue(option)
                    handle:Close()
                    if type(options.Callback) == "function" then task.spawn(options.Callback, option) end
                end)
            end
            sizeOpen()
        end
        listen(hit.MouseButton1Click, function()
            open = not open
            sizeOpen()
        end)
        function handle:SetVisible(value)
            frame.Visible = value == true
            if not frame.Visible then self:Close() end
        end
        handle:Refresh(choices)
        handle:SetValue(selectedValue)
        return handle
    end
    -- Opt-in searchable, categorized multi-select for Tower XP and similar menus.
    -- The existing Tab:Dropdown remains unchanged for all other settings.
    function Tab:ActionRow(options)
        options = options or {}
        local actions = options.Buttons or {}
        local frame = self:_card(62)
        local title, desc = headings(frame, options, #actions * 112 + 20)
        fitCardContent(frame, title, desc, 62)
        local buttons = {}
        for index, action in ipairs(actions) do
            local button = round(create("TextButton", {
                Text = tostring(action.Text or "Action"), Font = Enum.Font.GothamBold,
                TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
                Size = UDim2.fromOffset(104, 32), AnchorPoint = Vector2.new(1, .5),
                Position = UDim2.new(1, -12 - (#actions - index) * 112, .5, 0)
            }, frame), 8)
            themed(button, "BackgroundColor3", "Accent")
            themed(button, "TextColor3", "Text")
            buttons[index] = button
            listen(button.MouseButton1Click, function()
                if type(action.Callback) == "function" then task.spawn(action.Callback) end
            end)
        end
        return {Instance = {Frame = frame},
            SetButtonText = function(_, index, text) if buttons[index] then buttons[index].Text = tostring(text) end end,
            SetDesc = function(_, text) if desc then desc.Text = tostring(text or "") end end}
    end
    function Tab:MultiSelectDropdown(options)
        options = options or {}
        local items = options.Options or options.List or {}
        local categories = options.Categories or {"All", "Normal", "Evolved"}
        local maxSelections = math.max(1, tonumber(options.MaxSelections) or 2)
        local selected, selectedLookup = {}, {}
        local category = "All"
        local searchText = ""
        local open = false

        local frame = self:_card(58)
        frame.ClipsDescendants = true
        local title = headings(frame, options, 205)
        title.Position = UDim2.fromOffset(14, 19)

        local selector = round(create("Frame", {
            Position = UDim2.new(1, -202, 0, 11),
            Size = UDim2.fromOffset(190, 36),
            BorderSizePixel = 0
        }, frame), 8)
        themed(selector, "BackgroundColor3", "Input")
        makeStroke(selector)
        local summary = makeText(selector, "", 12, true, "Text")
        summary.Position = UDim2.fromOffset(10, 8)
        summary.Size = UDim2.new(1, -38, 0, 20)
        local arrow = makeIcon(selector, "chevron-down",
            UDim2.new(1, -25, 0, 10), 16, "Accent")
        local hit = create("TextButton", {
            Text = "", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 58)
        }, frame)

        local searchPanel = round(create("Frame", {
            Position = UDim2.fromOffset(9, 60),
            Size = UDim2.new(1, -18, 0, 32),
            BorderSizePixel = 0,
            Visible = false
        }, frame), 7)
        themed(searchPanel, "BackgroundColor3", "Input")
        makeStroke(searchPanel)
        local searchBox = create("TextBox", {
            Text = "", PlaceholderText = "Search towers...",
            ClearTextOnFocus = false,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Gotham, TextSize = 12,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -20, 1, 0)
        }, searchPanel)
        themed(searchBox, "TextColor3", "Text")
        themed(searchBox, "PlaceholderColor3", "Sub")

        local filterFrame = create("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 99),
            Size = UDim2.new(1, -18, 0, 28),
            Visible = false
        }, frame)
        local filterButtons = {}
        for index, name in ipairs(categories) do
            local button = round(create("TextButton", {
                Text = tostring(name), Font = Enum.Font.GothamMedium,
                TextSize = 12, AutoButtonColor = false,
                Position = UDim2.new((index - 1) / #categories, 2, 0, 0),
                Size = UDim2.new(1 / #categories, -4, 1, 0),
                BorderSizePixel = 0
            }, filterFrame), 6)
            themed(button, "BackgroundColor3", "Hover")
            themed(button, "TextColor3", "Text")
            filterButtons[name] = button
        end

        local optionList = create("ScrollingFrame", {
            Position = UDim2.fromOffset(9, 133),
            Size = UDim2.new(1, -18, 0, 0),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.Y,
            Visible = false
        }, frame)
        create("UIListLayout", {
            Padding = UDim.new(0, 3),
            SortOrder = Enum.SortOrder.LayoutOrder
        }, optionList)

        local handle = {Instance = {Frame = frame}, Value = {}}
        local function asName(item)
            return type(item) == "table" and tostring(item.Name or item.Title or "")
                or tostring(item or "")
        end
        local function normalize(value)
            return tostring(value or ""):lower()
        end
        local function displaySummary()
            if options.CompactSummary then
                summary.Text = #selected == 0 and "Select towers" or (tostring(#selected) .. " selected")
            elseif #selected == 0 then
                summary.Text = "Select towers (0/" .. maxSelections .. ")"
            else
                summary.Text = "(" .. tostring(#selected) .. "/" .. tostring(maxSelections) .. ") "
                    .. table.concat(selected, ", ")
            end
            title.Text = tostring(options.Title or "Select Towers")
            handle.Value = table.clone(selected)
        end

        local function render()
            for _, child in ipairs(optionList:GetChildren()) do
                if child:IsA("TextButton") or child:IsA("TextLabel") then
                    child:Destroy()
                end
            end
            local visibleItems = {}
            for _, item in ipairs(items) do
                local name = asName(item)
                local group = type(item) == "table"
                    and tostring(item.Category or "") or ""
                if name ~= ""
                    and (category == "All" or group == category)
                    and normalize(type(item) == "table" and (item.Label or name) or name):find(normalize(searchText), 1, true) then
                    visibleItems[#visibleItems + 1] = {Name = name, Label = type(item) == "table" and tostring(item.Label or name) or name, Category = group}
                end
            end
            for index, item in ipairs(visibleItems) do
                local checked = selectedLookup[item.Name] == true
                local button = round(create("TextButton", {
                    Text = (checked and "  ✓  " or "     ") .. item.Label,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = Enum.Font.GothamMedium, TextSize = 12,
                    BorderSizePixel = 0, AutoButtonColor = false,
                    LayoutOrder = index, BackgroundTransparency = checked and 0 or .25,
                    Size = UDim2.new(1, -5, 0, 28)
                }, optionList), 6)
                themed(button, "BackgroundColor3", "Hover")
                themed(button, "TextColor3", "Text")
                local tag = makeText(button, item.Category, 11, false, "Sub")
                tag.Visible = item.Category ~= ""
                tag.Position = UDim2.new(1, -78, 0, 6)
                tag.Size = UDim2.fromOffset(68, 16)
                tag.TextXAlignment = Enum.TextXAlignment.Right
                -- Row connections are owned by their buttons, which get replaced on filter/search.
                button.MouseButton1Click:Connect(function()
                    local oldIndex = table.find(selected, item.Name)
                    if oldIndex then
                        table.remove(selected, oldIndex)
                        selectedLookup[item.Name] = nil
                    else
                        if #selected >= maxSelections then
                            local removed = table.remove(selected, 1)
                            selectedLookup[removed] = nil
                        end
                        selected[#selected + 1] = item.Name
                        selectedLookup[item.Name] = true
                    end
                    displaySummary()
                    render()
                    if type(options.Callback) == "function" then
                        task.spawn(options.Callback, table.clone(selected))
                    end
                end)
            end
            if #visibleItems == 0 then
                local empty = makeText(optionList, "No matching towers", 12, false, "Sub")
                empty.Size = UDim2.new(1, 0, 0, 28)
            end
            for name, button in pairs(filterButtons) do
                button.BackgroundTransparency = name == category and .05 or .65
            end
            local count = math.max(1, #visibleItems)
            local listHeight = math.min(count, 6) * 31 + 4
            optionList.Size = UDim2.new(1, -18, 0, listHeight)
            if open then
                frame.Size = UDim2.new(1, 0, 0, 137 + listHeight)
            end
        end

        function handle:Close()
            open = false
            searchPanel.Visible = false
            filterFrame.Visible = false
            optionList.Visible = false
            arrow.Rotation = 0
            frame.Size = UDim2.new(1, 0, 0, 58)
        end
        function handle:Open()
            open = true
            searchPanel.Visible = options.Searchable ~= false
            filterFrame.Visible = #categories > 0 or options.ShowSelectionActions == true
            optionList.Visible = true
            arrow.Rotation = 180
            render()
        end
        function handle:SetValue(values)
            selected, selectedLookup = {}, {}
            if type(values) == "table" then
                for _, value in ipairs(values) do
                    local name = tostring(value)
                    if name ~= "" and not selectedLookup[name] then
                        selected[#selected + 1] = name
                        selectedLookup[name] = true
                        if #selected >= maxSelections then break end
                    end
                end
            end
            displaySummary()
            render()
        end
        function handle:SelectAll()
            for _, item in ipairs(items) do
                local name = asName(item)
                local group = type(item) == "table" and tostring(item.Category or "") or ""
                local label = type(item) == "table" and tostring(item.Label or name) or name
                if name ~= "" and not selectedLookup[name] and #selected < maxSelections
                    and (category == "All" or group == category)
                    and normalize(label):find(normalize(searchText), 1, true) then
                    selected[#selected + 1] = name
                    selectedLookup[name] = true
                end
            end
            displaySummary()
            render()
            if type(options.Callback) == "function" then task.spawn(options.Callback, table.clone(selected)) end
        end
        function handle:Clear()
            selected, selectedLookup = {}, {}
            displaySummary()
            render()
            if type(options.Callback) == "function" then task.spawn(options.Callback, {}) end
        end
        function handle:GetValue()
            return table.clone(selected)
        end
        function handle:Refresh(newItems)
            items = newItems or {}
            render()
        end

        listen(hit.MouseButton1Click, function()
            if open then handle:Close() else handle:Open() end
        end)
        listen(searchBox:GetPropertyChangedSignal("Text"), function()
            searchText = searchBox.Text
            render()
        end)
        for name, button in pairs(filterButtons) do
            listen(button.MouseButton1Click, function()
                category = name
                render()
            end)
        end

        if options.ShowSelectionActions then
            for index, action in ipairs({{Text = "Select All", Run = function() handle:SelectAll() end}, {Text = "Clear", Run = function() handle:Clear() end}}) do
                local button = round(create("TextButton", {
                    Text = action.Text, Font = Enum.Font.GothamMedium, TextSize = 12,
                    AutoButtonColor = false, BorderSizePixel = 0,
                    Position = UDim2.new((index - 1) / 2, 2, 0, 0),
                    Size = UDim2.new(.5, -4, 1, 0)
                }, filterFrame), 6)
                themed(button, "BackgroundColor3", "Hover")
                themed(button, "TextColor3", "Text")
                listen(button.MouseButton1Click, action.Run)
            end
        end
        handle:SetValue(options.Value or {})
        handle:Close()
        return handle
    end
    function Tab:Textbox(options)
        options = options or {}
        local frame = self:_card(62)
        local labelHolder = create("Frame", {
            BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)
        }, frame)
        padding(labelHolder, 0, 0)
        headings(labelHolder, options, 215)
        local inputFrame = round(create("Frame", {
            AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0),
            Size = UDim2.fromOffset(192, 34), BorderSizePixel = 0
        }, frame), 8)
        themed(inputFrame, "BackgroundColor3", "Input")
        makeStroke(inputFrame)
        local input = create("TextBox", {
            Text = tostring(options.Value or options.Default or ""),
            PlaceholderText = tostring(options.Placeholder or "Type here..."),
            Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = options.ClearTextOnFocus == true,
            TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 0), Size = UDim2.new(1, -18, 1, 0)
        }, inputFrame)
        themed(input, "TextColor3", "Text")
        themed(input, "PlaceholderColor3", "Sub")
        local handle = {Instance = {Frame = frame, LabelHolder = labelHolder}, Value = input.Text}
        function handle:SetValue(value)
            input.Text = tostring(value or "")
            self.Value = input.Text
        end
        function handle:GetValue() return input.Text end
        listen(input:GetPropertyChangedSignal("Text"), function()
            handle.Value = input.Text
        end)
        listen(input.FocusLost, function(entered)
            if type(options.Callback) == "function" then task.spawn(options.Callback, input.Text, entered) end
        end)
        return handle
    end
    Tab.Input = Tab.Textbox
    function Tab:Slider(options)
        options = options or {}
        local min = tonumber(options.Min or 0) or 0
        local max = tonumber(options.Max or 100) or 100
        local step = tonumber(options.Increment or options.Step or 1) or 1
        local frame = self:_card(70)
        local title = makeText(frame, options.Title or "Slider", 13, true)
        title.Position, title.Size = UDim2.fromOffset(14, 7), UDim2.new(1, -90, 0, 20)
        local valueLabel = makeText(frame, "", 12, true, "Accent")
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.Position, valueLabel.Size = UDim2.new(1, -80, 0, 7), UDim2.fromOffset(66, 20)
        local track = round(create("Frame", {
            Position = UDim2.fromOffset(15, 45), Size = UDim2.new(1, -30, 0, 5),
            BorderSizePixel = 0
        }, frame), 3)
        themed(track, "BackgroundColor3", "Off")
        local fill = round(create("Frame", {
            Size = UDim2.fromScale(0, 1), BorderSizePixel = 0
        }, track), 3)
        themed(fill, "BackgroundColor3", "Accent")
        local hit = create("TextButton", {
            Text = "", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 30)
        }, frame)
        local handle = {Value = tonumber(options.Value or options.Default or min) or min, Instance = {Frame = frame}}
        local function updateValue(v, callback)
            v = math.clamp(math.floor((v - min) / step + .5) * step + min, min, max)
            handle.Value = v
            valueLabel.Text = tostring(v) .. tostring(options.Suffix or "")
            fill.Size = UDim2.fromScale(max > min and (v - min) / (max - min) or 0, 1)
            if callback and type(options.Callback) == "function" then task.spawn(options.Callback, v) end
        end
        function handle:SetValue(v) updateValue(tonumber(v) or min, false) end
        local down = false
        local function fromX(x)
            local a = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
            updateValue(min + a * (max - min), true)
        end
        listen(hit.InputBegan, function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                down = true
                fromX(i.Position.X)
            end
        end)
        listen(UserInputService.InputChanged, function(i)
            if down and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then fromX(i.Position.X) end
        end)
        listen(UserInputService.InputEnded, function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then down = false end
        end)
        handle:SetValue(handle.Value)
        return handle
    end

    -- Standard controls self-register for global search.
    for _, kind in ipairs({
        "Section", "Banner", "Label", "Button", "Toggle",
        "Dropdown", "Textbox", "Slider"
    }) do
        local original = Tab[kind]
        Tab[kind] = function(tab, options, ...)
            local handle = original(tab, options, ...)
            local frame = handle and handle.Instance and handle.Instance.Frame
            registerSearchEntry(tab, kind, options, frame)
            return handle
        end
    end
    Tab.Input = Tab.Textbox

    local createTab = window.Tab
    function window:Tab(options)
        local tab = createTab(self, options)
        if searchInput.Text ~= "" then renderSearchResults() end
        return tab
    end
    return window
end

function Library:Notify(options)
    if self.ActiveWindow and self.ActiveWindow.Notify then
        self.ActiveWindow:Notify(options)
    end
end
function Library:ToggleTransparency(value)
    self.TransparencyEnabled = value == true
end
local oldWindow = Library.Window
function Library:Window(config)
    local window = oldWindow(self, config)
    self.ActiveWindow = window
    return window
end


-- Macro Hub V1: refreshed UI, boot animation and state-driven glow
local _MacroHubV3PreviousWindow = Library.Window
function Library:Window(config)
    local window = _MacroHubV3PreviousWindow(self, config)
    local gui = window.Instance
    local main = gui and gui:FindFirstChild("Main")
    local content = main and main:FindFirstChild("Content")
    if not main or not content then return window end

    local TweenService = game:GetService("TweenService")
    local WHITE = Color3.new(1, 1, 1)
    local BLUE = Color3.fromRGB(58, 156, 255)
    local CYAN = Color3.fromRGB(105, 222, 255)
    local FARM_PRIMARY = Color3.fromRGB(43, 212, 142)
    local FARM_DARK = Color3.fromRGB(13, 125, 91)
    local FARM_SHINE = Color3.fromRGB(139, 255, 194)
    local REC_PRIMARY = Color3.fromRGB(246, 73, 112)
    local REC_DARK = Color3.fromRGB(137, 30, 68)
    local REC_SHINE = Color3.fromRGB(255, 171, 191)
    local TRANSITION_PRIMARY = Color3.fromRGB(251, 192, 43)
    local TRANSITION_DARK = Color3.fromRGB(146, 88, 12)
    local TRANSITION_SHINE = Color3.fromRGB(255, 237, 154)
    local innerGradients = {}

    -- Only page headings receive the blue gradient; controls retain their themed text colors.
    local function textGradient()
        if window.Theme == "Light" then
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 99, 193)),
                ColorSequenceKeypoint.new(.52, Color3.fromRGB(30, 139, 216)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 82, 177))
            })
        end
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(125, 214, 255)),
            ColorSequenceKeypoint.new(.52, Color3.fromRGB(57, 157, 247)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(64, 112, 230))
        })
    end

    local heading = window.TabDisplay or content:FindFirstChild("TabDisplay")
    if heading and heading:IsA("TextLabel") then
        local grad = Instance.new("UIGradient")
        grad.Name = "V3BlueText"
        grad.Color = textGradient()
        grad.Rotation = 0
        grad.Parent = heading
        heading.TextColor3 = WHITE
        innerGradients[#innerGradients + 1] = {heading, grad}
    end

    local border = main:FindFirstChildOfClass("UIStroke")
    local rim = Instance.new("Frame")
    rim.Name = "V3ActivityRim"
    rim.Active = false
    rim.BackgroundTransparency = 1
    rim.BorderSizePixel = 0
    rim.Position = UDim2.fromOffset(4, 4)
    rim.Size = UDim2.new(1, -8, 1, -8)
    rim.Parent = main
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 11)
    corner.Parent = rim
    local rimStroke = Instance.new("UIStroke")
    rimStroke.Thickness = 2.5
    rimStroke.Transparency = 1
    rimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    rimStroke.Parent = rim
    local borderGradient = Instance.new("UIGradient")
    borderGradient.Name = "V3ActivityGradient"
    borderGradient.Enabled = false
    if border then borderGradient.Parent = border end
    local farming, recording = false, false
    local statusGlow, mode
    local transitionWords = {"waiting", "loading", "serverhopping", "serverhop", "teleporting", "restarting"}
    local function getStatusGlow(value)
        local normalized = tostring(value or ""):lower()
        if normalized:find("not owned", 1, true)
            or normalized:find("required", 1, true)
            or normalized:find("missing", 1, true)
            or normalized:find("error", 1, true)
            or normalized:find("failed", 1, true) then
            return "alert"
        end

        normalized = normalized:gsub("server[%s%-]+hop", "serverhop")
        if normalized:find("searching for map", 1, true) or normalized:find("returning to lobby", 1, true) then
            return "transition"
        end
        for _, word in ipairs(transitionWords) do
            if normalized:find("%f[%a]" .. word .. "%f[%A]") then
                return "transition"
            end
        end
    end
    local pulseOuter, pulseInner, travelingShine

    local function stopGlowAnimations()
        if pulseOuter then pulseOuter:Cancel(); pulseOuter = nil end
        if pulseInner then pulseInner:Cancel(); pulseInner = nil end
        if travelingShine then travelingShine:Cancel(); travelingShine = nil end
    end

    local function renderGlow(force)
        local nextMode = recording and "recording" or statusGlow or (farming and "farm" or "idle")
        if nextMode == mode and not force then return end
        mode = nextMode
        stopGlowAnimations()

        if mode == "idle" then
            borderGradient.Enabled = false
            borderGradient.Rotation = 0
            rimStroke.Transparency = 1
            if border then
                border.Thickness = 1
                border.Transparency = .25
                border.Color = window.Theme == "Light"
                    and Color3.fromRGB(191, 208, 233) or Color3.fromRGB(39, 57, 91)
            end
            return
        end

        local isRed = mode == "recording" or mode == "alert"
        local primary, dark, shine
        if isRed then
            primary, dark, shine = REC_PRIMARY, REC_DARK, REC_SHINE
        elseif mode == "transition" then
            primary, dark, shine = TRANSITION_PRIMARY, TRANSITION_DARK, TRANSITION_SHINE
        else
            primary, dark, shine = FARM_PRIMARY, FARM_DARK, FARM_SHINE
        end
        local pulseSpeed = isRed and 1.2 or 1.5

        -- A subtle inset glow supports the thin border, without a heavy neon ring.
        rimStroke.Color = primary
        rimStroke.Thickness = 2.5
        rimStroke.Transparency = .94

        if border then
            border.Color = WHITE
            border.Thickness = 1.7
            border.Transparency = .30
            borderGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, dark),
                ColorSequenceKeypoint.new(.2, primary),
                ColorSequenceKeypoint.new(.36, shine),
                ColorSequenceKeypoint.new(.52, primary),
                ColorSequenceKeypoint.new(.75, dark),
                ColorSequenceKeypoint.new(1, dark)
            })
            borderGradient.Rotation = 0
            borderGradient.Enabled = true

            -- A moving highlight around the rim, plus a slow breathing effect.
            travelingShine = TweenService:Create(borderGradient,
                TweenInfo.new(isRed and 6.5 or 8, Enum.EasingStyle.Linear,
                    Enum.EasingDirection.InOut, -1),
                {Rotation = 360})
            travelingShine:Play()

            pulseOuter = TweenService:Create(border,
                TweenInfo.new(pulseSpeed, Enum.EasingStyle.Sine,
                    Enum.EasingDirection.InOut, -1, true),
                {Transparency = .15})
            pulseOuter:Play()
        end

        pulseInner = TweenService:Create(rimStroke,
            TweenInfo.new(pulseSpeed, Enum.EasingStyle.Sine,
                Enum.EasingDirection.InOut, -1, true),
            {Transparency = .83})
        pulseInner:Play()
    end

    function window:SetFarmGlow(enabled)
        farming = enabled == true
        renderGlow()
    end
    function window:SetRecordingGlow(enabled)
        recording = enabled == true
        renderGlow()
    end
    function window:SetActivityGlow(value)
        value = tostring(value or "idle"):lower()
        recording = value == "recording"
        farming = value == "farm" or value == "farming"
        renderGlow()
    end

    -- Keep the rim synchronized with automation status changes, not just toggle changes.
    local baseSetProfileStatus = window.SetProfileStatus
    function window:SetProfileStatus(value)
        local nextStatusGlow = getStatusGlow(value)
        if statusGlow ~= nextStatusGlow then
            statusGlow = nextStatusGlow
            renderGlow()
        end
        baseSetProfileStatus(self, value)
    end

    renderGlow(true)

    local themeConnection = window.ThemeChanged:Connect(function()
        task.delay(.27, function()
            if not gui.Parent then return end
            local colors = textGradient()
            for _, pair in ipairs(innerGradients) do
                if pair[1].Parent and pair[2].Parent then
                    pair[2].Color = colors
                    pair[1].TextColor3 = WHITE
                end
            end
            renderGlow(true)
        end)
    end)

    local function bootSplash()
        if not gui.Parent then return end
        local splash = Instance.new("CanvasGroup")
        splash.Name = "V3BootSplash"
        splash.Size = UDim2.fromScale(1, 1)
        splash.BackgroundColor3 = Color3.fromRGB(7, 14, 29)
        splash.BorderSizePixel = 0
        splash.Active = true
        splash.ZIndex = 50
        splash.Parent = main
        local roundSplash = Instance.new("UICorner")
        roundSplash.CornerRadius = UDim.new(0, 14)
        roundSplash.Parent = splash

        local function makeLabel(name, str, size, y, color, font)
            local t = Instance.new("TextLabel")
            t.Name, t.Text = name, str
            t.Font = font or Enum.Font.Gotham
            t.TextSize = size
            t.TextColor3 = color
            t.BackgroundTransparency = 1
            t.TextXAlignment = Enum.TextXAlignment.Center
            t.AnchorPoint = Vector2.new(.5, .5)
            t.Position = UDim2.new(.5, 0, .5, y)
            t.Size = UDim2.new(1, -28, 0, size + 8)
            t.ZIndex = 51
            t.Parent = splash
            return t
        end

        local logo = Instance.new("ImageLabel")
        logo.Name = "SplashLogo"
        logo.AnchorPoint = Vector2.new(.5, .5)
        logo.Position = UDim2.new(.5, 0, .5, -57)
        logo.Size = UDim2.fromOffset(60, 60)
        logo.BackgroundTransparency = 1
        logo.ScaleType = Enum.ScaleType.Fit
        logo.Image = (config and config.Icon) or "rbxassetid://76956733094432"
        logo.ZIndex = 52
        logo.Parent = splash

        local ring = Instance.new("Frame")
        ring.Name = "Spinner"
        ring.AnchorPoint = Vector2.new(.5, .5)
        ring.Position = logo.Position
        ring.Size = UDim2.fromOffset(95, 95)
        ring.BackgroundTransparency = 1
        ring.ZIndex = 51
        ring.Parent = splash
        local ringCorner = Instance.new("UICorner")
        ringCorner.CornerRadius = UDim.new(1, 0)
        ringCorner.Parent = ring
        local ringStroke = Instance.new("UIStroke")
        ringStroke.Color = WHITE
        ringStroke.Thickness = 3
        ringStroke.Parent = ring
        local ringGradient = Instance.new("UIGradient")
        ringGradient.Color = ColorSequence.new(BLUE, CYAN)
        ringGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(.55, 1),
            NumberSequenceKeypoint.new(1, 0)
        })
        ringGradient.Parent = ringStroke
        TweenService:Create(ringGradient,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
            {Rotation = 360}):Play()

        local title = makeLabel("SplashTitle", "", 20, 20, WHITE, Enum.Font.GothamBold)
        title.RichText = true
        local status = makeLabel("SplashStatus", "Preparing interface...", 12, 49, Color3.fromRGB(151, 168, 197))
        local percentage = makeLabel("SplashPercent", "0%", 11, 85, CYAN, Enum.Font.GothamBold)
        local track = Instance.new("Frame")
        track.Name = "ProgressTrack"
        track.AnchorPoint = Vector2.new(.5, .5)
        track.Position = UDim2.new(.5, 0, .5, 68)
        track.Size = UDim2.fromOffset(222, 4)
        track.BorderSizePixel = 0
        track.BackgroundColor3 = Color3.fromRGB(42, 60, 96)
        track.ZIndex = 51
        track.Parent = splash
        local trackCorner = Instance.new("UICorner")
        trackCorner.CornerRadius = UDim.new(1, 0)
        trackCorner.Parent = track
        local fill = Instance.new("Frame")
        fill.Size = UDim2.fromScale(0, 1)
        fill.BackgroundColor3 = BLUE
        fill.BorderSizePixel = 0
        fill.ZIndex = 52
        fill.Parent = track
        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(1, 0)
        fillCorner.Parent = fill
        local fillGradient = Instance.new("UIGradient")
        fillGradient.Color = ColorSequence.new(BLUE, CYAN)
        fillGradient.Parent = fill

        task.spawn(function()
            local str = string.upper(tostring((config and config.Title) or "Macro Hub"))
            local function renderTitle(value)
                if str == "MACRO HUB" then
                    title.Text = value:sub(1, 6) .. '<font color="#00D7C7">' .. value:sub(7) .. '</font>'
                else
                    title.Text = value
                end
            end
            local glyphs = "#@%&$*?/=+!~"
            local begin = os.clock()
            while splash.Parent and os.clock() - begin < .7 do
                local revealed = math.floor((os.clock() - begin) / .7 * #str)
                local chars = {}
                for i = 1, #str do
                    local ch = str:sub(i, i)
                    local x = math.random(#glyphs)
                    chars[i] = (i <= revealed or ch == " ") and ch or glyphs:sub(x, x)
                end
                renderTitle(table.concat(chars))
                task.wait(.04)
            end
            if splash.Parent then renderTitle(str) end
        end)

        task.spawn(function()
            local steps = {
                {"Preparing interface", .30},
                {"Loading controls", .62},
                {"Applying visual effects", .90},
                {"Ready", 1}
            }
            for _, item in ipairs(steps) do
                if not splash.Parent then return end
                status.Text = item[1] .. (item[2] < 1 and "..." or "")
                percentage.Text = tostring(math.floor(item[2] * 100)) .. "%"
                TweenService:Create(fill, TweenInfo.new(.32, Enum.EasingStyle.Quart),
                    {Size = UDim2.fromScale(item[2], 1)}):Play()

                local pulse = Instance.new("Frame")
                pulse.AnchorPoint = Vector2.new(.5, .5)
                pulse.Position = logo.Position
                pulse.Size = UDim2.fromOffset(68, 68)
                pulse.BackgroundTransparency = 1
                pulse.ZIndex = 51
                pulse.Parent = splash
                local pc = Instance.new("UICorner")
                pc.CornerRadius = UDim.new(1, 0)
                pc.Parent = pulse
                local ps = Instance.new("UIStroke")
                ps.Color = BLUE
                ps.Thickness = 2
                ps.Transparency = .4
                ps.Parent = pulse
                TweenService:Create(pulse, TweenInfo.new(.7),
                    {Size = UDim2.fromOffset(225, 225)}):Play()
                TweenService:Create(ps, TweenInfo.new(.7),
                    {Transparency = 1}):Play()
                task.delay(.75, function()
                    if pulse.Parent then pulse:Destroy() end
                end)
                task.wait(.34)
            end
            task.wait(.12)
            if not splash.Parent then return end
            local flash = Instance.new("Frame")
            flash.Name = "PowerOnLine"
            flash.AnchorPoint = Vector2.new(.5, .5)
            flash.Position = UDim2.fromScale(.5, .5)
            flash.Size = UDim2.fromOffset(0, 2)
            flash.BackgroundColor3 = WHITE
            flash.BorderSizePixel = 0
            flash.ZIndex = 53
            flash.Parent = splash
            TweenService:Create(flash, TweenInfo.new(.2),
                {Size = UDim2.new(1, 0, 0, 2)}):Play()
            task.wait(.2)
            TweenService:Create(flash, TweenInfo.new(.32),
                {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1}):Play()
            TweenService:Create(splash, TweenInfo.new(.43),
                {GroupTransparency = 1}):Play()
            task.wait(.48)
            if splash.Parent then splash:Destroy() end
        end)
    end

    gui.Destroying:Connect(function()
        themeConnection:Disconnect()
        stopGlowAnimations()
    end)
    if not (config and config.Config and config.Config.BootSplash == false) then
        task.defer(bootSplash)
    end
    return window
end

return Library


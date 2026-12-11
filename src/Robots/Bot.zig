name: Name,
version: u32,
/// Many bots will announce as compatible with, this is that with.
requesting: ?Browser = null,

pub const unknown: Bot = .{
    .name = .unknown,
    .version = 0,
    .requesting = .unknown,
};
pub const malicious_bot: Bot = .{
    .name = .other_malicious,
    .version = 0,
};

const Bot = @This();

pub const Name = enum {
    /// LLM training set scraper
    /// ignores robots.txt
    abliterantbot,
    /// Hostile plagiarism bot
    academicbotrtu,
    /// closed SEO bot
    ahrefsbot,
    /// LLM model training set scraper
    /// aggressive
    /// ignores robots.txt
    amazonbot,
    /// very aggressive
    /// ignores robots.txt
    amzn_searchbot,
    /// AI answer scraper
    /// ignores robots.txt
    amzn_user,
    /// Very aggressive
    /// poorly maintained (fix your caching system)
    /// behaves like an LLM training set scraper
    applebot,
    /// Ignores robots.txt, but isn't considered malicious here because
    /// Archive.org has a reputation for going out of their way to be extremely
    /// ethical, and a good web citizen.
    archiveorgbot,
    /// Closed SEO bot
    backlinksextendedbot,
    /// Closed SEO bot
    barkrowler,
    /// Microsoft Bing search crawler
    /// Obviously unmaintained
    bingbot,
    /// Publicly brags about intentionally ignoring robots.txt
    /// note: witaf is wrong with you?!
    bravebot,
    /// Bytedance LLM model training set scraper, aggressive
    bytespider,
    /// LLM training set scraper, Common Crawl, (poorly maintained bot)
    ccbot,
    /// AI answer scraper
    claude_searchbot,
    /// LLM model scraping bot
    /// agressive
    claudebot,
    /// AI search bot
    crolbot,
    /// Closed SEO bot
    dataforseobot,
    /// Closed SEO bot
    /// Link/OpenGraph scanner. Allowed, and expected to ignore robots.tit
    discordbot,
    /// Closed SEO bot
    dotbot,
    /// Seems to be a search crawler
    duckduckbot,
    /// Extremely hostile crawler
    /// non-responsive to contact
    dxxsearch,
    /// LLM training set scraper
    /// https://elevenlabs.io/docs/bots
    /// buys/sells data, or crawls unidentified.
    elevenlabscrawler,
    /// LLM training set scraper
    /// Malformed UA
    epochal,
    /// LLM model training set scraper
    /// aggressive
    /// ignores robots.txt
    exasearchbot,
    /// The only actively maintained popular search crawler
    googlebot,
    /// LLM training set scraper
    googleother,
    /// LLM training set scraper
    gptbot,
    /// LLM slop
    /// lies about behavior
    /// Kaupr https://kaupr.com/about/crawler
    kaupr,
    /// LLM search crawler
    /// ignores robots.txt
    keenable_user,
    /// LLM training set scraper
    /// ignores robots.txt
    /// Malformed UA
    keenablebot,
    /// Link/OpenGraph scanner for IRC clients
    /// Expected to ignore robots.txt
    lounge_irc_client,
    /// LLM training set scraper
    /// Repeatedly breaks in ways harmful to sites.
    metaexternalagent,
    // uh...?
    mj12bot,
    /// Open source engine and crawler https://github.com/mwmbl/mwmbl/
    /// mostly AI slop
    mwmbl,
    /// AI answer scraper
    /// persistent
    oai_searchbot,
    /// Implementation when unable to ID a bot with suspicious traffic.
    other_malicious,
    /// LLM training set scraper
    perplexitybot,
    /// LLM training/search scraper
    /// malformed UA
    /// non-responsive to contact
    reflectionbot,
    /// AI scraper
    /// malicious; (ignores robots.txt, repeated retries on 502)
    scrybot,
    /// Closed SEO bot (semrush) tries to evade robots.txt
    siteauditbot,
    /// Hobby bot?
    /// non-responsive to contact
    sleepbot,
    /// For profit search crawler (+https://sofya.co/bot)
    /// Ignores X-Robots-Tag
    sofyabot,
    /// web search crawler https://www.sogou.com/docs/help/webmasters.htm#07
    /// Ignores X-Robots-Tag
    sogou_web_spider,
    /// non-responsive to contact
    techspybot,
    /// Closed SEO bot
    /// ignores robots.txt
    youbot,
    /// Closed SEO bot
    zoominfobot,

    unknown,

    pub fn isMalicious(n: Name) bool {
        return switch (n) {
            .abliterantbot, // ignores robots.txt
            .amazonbot,
            .amzn_searchbot, // ignores robots.txt
            .bravebot,
            .claude_searchbot,
            .claudebot,
            .dxxsearch, // hyper aggressive
            .elevenlabscrawler, // buys data, or fails to ident
            .epochal, // malformed UA
            .exasearchbot,
            .keenable_user,
            .keenablebot, //
            .metaexternalagent, // buggy crawler that can't behave
            .mj12bot,
            .other_malicious,
            .reflectionbot, // sends broken data
            .scrybot, // non-responsive to contact
            .techspybot, // non-responsive to contact
            .youbot, // non-responsive to contact, ignores robots.txt
            .sogou_web_spider, // ignores robots.txt
            .kaupr, // lies about behavior
            => true,

            .academicbotrtu,
            .ahrefsbot,
            .amzn_user,
            .applebot,
            .archiveorgbot,
            .backlinksextendedbot,
            .barkrowler,
            .bingbot,
            .bytespider,
            .ccbot,
            .crolbot,
            .dataforseobot,
            .discordbot,
            .dotbot,
            .duckduckbot,
            .googlebot,
            .googleother,
            .gptbot,
            .lounge_irc_client,
            .mwmbl,
            .oai_searchbot,
            .perplexitybot,
            .siteauditbot,
            .sleepbot,
            .sofyabot, // ignores x-robots-tag but seems to be trying
            .zoominfobot,
            => false,

            .unknown, // assume good faith :/
            => false,
        };
    }

    pub fn seoBot(n: Name) bool {
        return switch (n) {
            .academicbotrtu,
            .ahrefsbot,
            .amzn_searchbot, // ignores robots.txt
            .backlinksextendedbot,
            .barkrowler,
            .bravebot,
            .bytespider,
            .claude_searchbot,
            .dataforseobot,
            .dotbot,
            .duckduckbot,
            .dxxsearch,
            .elevenlabscrawler, // buys data, or fails to ident
            .epochal, // malformed UA
            .exasearchbot,
            .mj12bot,
            .scrybot, // non-responsive to contact
            .siteauditbot,
            .sleepbot,
            .techspybot, // non-responsive to contact
            .youbot, // non-responsive to contact, ignores robots.txt
            .zoominfobot,
            .kaupr, // lies about behavior
            => true,

            .abliterantbot, // ignores robots.txt
            .amazonbot,
            .amzn_user,
            .applebot,
            .archiveorgbot,
            .bingbot,
            .ccbot,
            .claudebot,
            .crolbot,
            .googlebot,
            .googleother,
            .gptbot,
            .keenable_user,
            .keenablebot,
            .metaexternalagent, // buggy crawler that can't behave
            .mwmbl,
            .oai_searchbot,
            .perplexitybot,
            .reflectionbot, // sends broken data
            .sofyabot,
            .sogou_web_spider,
            => false,

            // robots.txt doesn't apply so returns a friendly name
            .discordbot => false,
            .lounge_irc_client => false,
            .other_malicious => true,
            .unknown => false, // assume good faith :/
        };
    }

    pub fn llmScraper(n: Name) bool {
        return switch (n) {
            .academicbotrtu,
            .ahrefsbot,
            .applebot,
            .archiveorgbot,
            .backlinksextendedbot,
            .bingbot,
            .dataforseobot,
            .discordbot,
            .duckduckbot,
            .googlebot,
            .lounge_irc_client,
            .mwmbl,
            .siteauditbot,
            .sofyabot,
            .zoominfobot,
            => false,

            .abliterantbot, // ignores robots.txt
            .amazonbot,
            .amzn_searchbot, // ignores robots.txt
            .amzn_user,
            .barkrowler,
            .bravebot,
            .bytespider,
            .ccbot,
            .claude_searchbot,
            .claudebot,
            .kaupr, // lies about behavior
            .crolbot,
            .dotbot,
            .dxxsearch,
            .elevenlabscrawler, // buys data, or fails to ident
            .epochal, // malformed UA
            .exasearchbot,
            .googleother,
            .gptbot,
            .keenable_user,
            .keenablebot,
            .metaexternalagent, // buggy crawler that can't behave
            .mj12bot,
            .oai_searchbot,
            .other_malicious,
            .perplexitybot,
            .reflectionbot, // sends broken data
            .scrybot, // non-responsive to contact
            .sleepbot,
            .sogou_web_spider,
            .techspybot, // non-responsive to contact
            .youbot, // non-responsive to contact, ignores robots.txt
            => true,

            .unknown => false, // assume good faith :/
        };
    }

    pub fn robotsTxtName(n: Name) [:0]const u8 {
        return switch (n) {
            .abliterantbot => "AbliterantBot",
            .academicbotrtu => "AcademicBotRTU",
            .ahrefsbot => "AhrefsBot",
            .amazonbot => "Amazonbot",
            .amzn_searchbot => "Amzn-SearchBot",
            .amzn_user => "Amzn-User",
            .applebot => "Applebot",
            .archiveorgbot => "archive.org_bot",
            .backlinksextendedbot => "BacklinksExtendedBot",
            .barkrowler => "Barkrowler",
            .bingbot => "Bingbot",
            .bravebot => "Bravebot",
            .bytespider => "Bytespider",
            .ccbot => "CCBot",
            .claude_searchbot => "Claude-SearchBot",
            .claudebot => "ClaudeBot",
            .crolbot => "CrolBot",
            .dataforseobot => "DataForSeoBot",
            .dotbot => "DotBot",
            .duckduckbot => "DuckDuckBot",
            .dxxsearch => "DXXSearch",
            .elevenlabscrawler => "ElevenlabsCrawler",
            .epochal => "Epochal-Search",
            .exasearchbot => "ExaSearchBot",
            .googlebot => "GoogleBot",
            .googleother => "GoogleOther",
            .gptbot => "GPTBot",
            .kaupr => "Kaupr",
            .keenable_user => "Keenable-User",
            .keenablebot => "KeenableBot",
            .metaexternalagent => "meta-externalagent",
            .mj12bot => "MJ12bot",
            .mwmbl => "mwmbl", // guess
            .oai_searchbot => "OAI-SearchBot",
            .perplexitybot => "PerplexityBot",
            .reflectionbot => "Reflectionbot",
            .scrybot => "ScryBot",
            .siteauditbot => "SiteAuditBot",
            .sleepbot => "SleepBot",
            .sofyabot => "SofyaBot",
            .sogou_web_spider => "Sogou web spider", // sourced from https://www.sogou.com/robots.txt
            .techspybot => "TechSpyBot",
            .youbot => "YouBot",
            .zoominfobot => "ZoominfoBot",

            // robots.txt doesn't apply so returns a friendly name
            .discordbot => "DiscordBot",
            .lounge_irc_client => "Lounge (IRC helper)",
            .other_malicious => "Malicious Bot",
            .unknown => "Other Unknown Bot",
        };
    }

    pub fn verIdent(comptime name: Name) ?[]const u8 {
        return switch (name) {
            .abliterantbot => "AbliterantBot/",
            .academicbotrtu => null, // TODO
            .ahrefsbot => null, // TODO
            .amazonbot => null, // TODO
            .amzn_searchbot => "Amzn-SearchBot/",
            .amzn_user => null, // TODO
            .applebot => "Applebot/",
            .backlinksextendedbot => null, // TODO
            .barkrowler => null, // TODO
            .bingbot => "bingbot/",
            .bravebot => null, // TODO
            .bytespider => null, // TODO
            .ccbot => null, // TODO
            .claude_searchbot => "Claude-SearchBot/",
            .claudebot => "ClaudeBot/",
            .crolbot => "CrolBot/",
            .dataforseobot => null, // TODO
            .discordbot => "Discordbot/",
            .dotbot => null, // TODO
            .duckduckbot => null, // TODO
            .dxxsearch => null, // TODO
            .elevenlabscrawler => "ElevenlabsCrawler/",
            .epochal => "Epochal-Search/",
            .exasearchbot => null, // TODO
            .googlebot => "Googlebot/",
            .googleother => null,
            .gptbot => "GPTBot/",
            .kaupr => "Kaupr/",
            .keenable_user => null, // TODO
            .keenablebot => "KeenableBot/",
            .lounge_irc_client => null,
            .metaexternalagent => null,
            .mj12bot => null, // TODO
            .mwmbl => "mwmbl/",
            .oai_searchbot => null, // TODO
            .perplexitybot => null, // TODO
            .reflectionbot => "Reflectionbot/",
            .scrybot => "ScryBot/",
            .siteauditbot => null, // TODO
            .sleepbot => null, // TODO
            .sofyabot => "SofyaBot/",
            .sogou_web_spider => "Sogou web spider/",
            .techspybot => "TechSpyBot/",
            .youbot => "YouBot/",
            .zoominfobot => null, // TODO

            .other_malicious => null,
            .archiveorgbot => null,
            .unknown => null,
        };
    }

    pub fn ident(comptime name: Name, str: []const u8) bool {
        return switch (name) {
            .applebot => endsWith(u8, str, "Applebot/0.1; +http://www.apple.com/go/applebot)"),
            .bingbot => find(u8, str, "compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm)") != null,
            .claude_searchbot => endsWith(u8, str, "compatible; Claude-SearchBot/1.0; +claudebot@anthropic.com)"),
            .claudebot => endsWith(u8, str, "compatible; ClaudeBot/1.0; +claudebot@anthropic.com)"),
            .discordbot => eql(u8, str, "Mozilla/5.0 (compatible; Discordbot/2.0; +https://discordapp.com)"),
            .googlebot => endsWith(u8, str, "Googlebot/2.1; +http://www.google.com/bot.html)"),
            .googleother => endsWith(u8, str, "GoogleOther"),
            .gptbot => endsWith(u8, str, "compatible; GPTBot/1.2; +https://openai.com/gptbot)"),
            .lounge_irc_client => eql(u8, str, "Mozilla/5.0 (compatible; The Lounge IRC Client; +https://github.com/thelounge/thelounge) facebookexternalhit/1.1 Twitterbot/1.0"),
            .metaexternalagent => eql(u8, str, "meta-externalagent/1.1 (+https://developers.facebook.com/docs/sharing/webmasters/crawler)"),
            .reflectionbot => startsWith(u8, str, "Mozilla/5.0 (compatible; Reflectionbot/1.0; +https://reflection.ai/bot)"),
            .scrybot => startsWith(u8, str, "ScryBot/1.0 (+https://scry.io; ethical public-content crawler)"),
            .sogou_web_spider => find(u8, str, "Sogou web spider/") != null,
            .youbot => startsWith(u8, str, "Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; YouBot/1.0"),

            .abliterantbot,
            .academicbotrtu,
            .ahrefsbot,
            .amazonbot,
            .amzn_searchbot,
            .amzn_user,
            .backlinksextendedbot,
            .barkrowler,
            .bravebot,
            .bytespider,
            .ccbot,
            .crolbot,
            .dataforseobot,
            .dotbot,
            .duckduckbot,
            .dxxsearch,
            .elevenlabscrawler,
            .epochal,
            .exasearchbot,
            .kaupr,
            .keenable_user,
            .keenablebot,
            .mj12bot,
            .mwmbl,
            .oai_searchbot,
            .perplexitybot,
            .siteauditbot,
            .sleepbot,
            .sofyabot,
            .techspybot,
            .zoominfobot,
            => find(u8, str, comptime name.robotsTxtName()) != null, // TODO improve search

            .other_malicious => false,
            .unknown => false,
            .archiveorgbot => false,
        };
    }

    test {
        std.testing.refAllDecls(@This());
    }
};

pub fn resolve(str: []const u8) ?Bot {
    const E = @typeInfo(Name).@"enum";
    inline for (E.field_values) |bot_int| {
        const name: Name = @fromBackingInt(bot_int);
        if (Name.ident(name, str)) {
            const version_id = comptime name.verIdent();
            if (version_id) |vid| {
                return .{ .name = name, .version = parseVersion(str, vid) catch 0 };
            } else return .{ .name = name, .version = 0 };
        }
    }

    return null;
}

fn parseVersion(str: []const u8, comptime target: []const u8) error{Invalid}!u32 {
    if (find(u8, str, target)) |idx| {
        const start = idx + target.len;
        // 3 is the minimum reasonable tail for a version
        if (str.len < start + 3) return error.Invalid;
        const end = findScalarPos(u8, str, start, '.') orelse return error.Invalid;
        return parseInt(u32, str[start..end], 10) catch return error.Invalid;
    } else return error.Invalid;
}

pub const rules = struct {
    pub const all: []const Robots.RuleFn = &.{
        rules.knownSubnet,
        rules.expectedLanguages,
        rules.expectedParamDepth,
    };

    pub fn rfc9110_10_1_2(ua: UserAgent, r: *const Request, score: *f16) void {
        // https://www.rfc-editor.org/rfc/rfc9110#section-10.1.2

        _ = ua;
        _ = r;
        _ = score;
        if (false) {}
    }

    pub fn knownSubnet(ua: UserAgent, r: *const Request, score: *f16) void {
        if (ua.agent != .bot) return;

        if (bots.get(ua.agent.bot.name).network) |nw| {
            for (nw.nets) |net| {
                if (startsWith(u8, r.remote_addr, net)) break;
            } else {
                if (nw.exaustive) score.* = @max(score.*, 1.0);
            }
        }
    }

    /// Experimental rule that has high strength as a heuristic. Currently
    /// unimplemented as without a feedback mechanism it's specificity is too
    /// low, and introduces unwelcome bias & noise.
    pub fn expectedLanguages(ua: UserAgent, r: *const Request, score: *f16) void {
        _ = ua;
        _ = r;
        _ = score;
    }

    pub fn expectedParamDepth(ua: UserAgent, r: *const Request, score: *f16) void {
        acceptEncodingDepth(ua, r, score);
    }

    /// All browsers accept all 4 (order is high signal as well)
    fn acceptEncodingDepth(_: UserAgent, r: *const Request, score: *f16) void {
        var add: f16 = 0.3;

        if (r.accept.encoding) |encode| {
            if (encode.br) add -= 0.1;
            if (encode.deflate) add -= 0.1;
            if (encode.zstd) add -= 0.1;
            if (encode.gzip) add -= 0.1;
        } else add += 1.0;

        score.* = score.* + add;
    }

    fn secClientHints(ua: UserAgent, r: *const Request, score: *f16) void {
        secClientHintsUA(ua, r, score);
    }

    fn secClientHintsUA(_: UserAgent, r: *const Request, score: *f16) void {
        if (r.headers.getCustom("HTTP_SEC_CH_UA")) |list| {
            if (list.list.items.len > 1) {
                score.* +|= 0.5;
                return;
            }
            if (startsWith(u8, list.list.items[0], "\"Not_A Brand\";v=\"")) {
                score.* +|= 0.5;
            }
        }
    }
};

/// This isn't the final implementation, I'm just demoing some ideas
pub const Network = struct {
    nets: []const []const u8,
    exaustive: bool = true,

    pub const cloud_gcp: Network = .{
        .nets = &.{
            "35.224.0.0/12",
            "35.240.0.0/13",
            "35.208.0.0/12",
        },
        .exaustive = false,
    };
};

pub const Identity = struct {
    bot: Bot.Name,
    network: ?Network,
};

pub const bots: std.EnumArray(Name, Identity) = .{
    .values = [@typeInfo(Name).@"enum".field_names.len]Identity{
        .{ .bot = .abliterantbot, .network = null },
        .{ .bot = .academicbotrtu, .network = null },
        .{ .bot = .ahrefsbot, .network = null },
        .{ .bot = .amazonbot, .network = null },
        .{ .bot = .amzn_searchbot, .network = null },
        .{ .bot = .amzn_user, .network = null },
        .{ .bot = .applebot, .network = null },
        .{ .bot = .archiveorgbot, .network = null },
        .{ .bot = .backlinksextendedbot, .network = null },
        .{ .bot = .barkrowler, .network = null },
        .{ .bot = .bingbot, .network = null },
        .{ .bot = .bravebot, .network = null },
        .{ .bot = .bytespider, .network = null },
        .{ .bot = .ccbot, .network = null },
        .{ .bot = .claude_searchbot, .network = null },
        .{ .bot = .claudebot, .network = null },
        .{ .bot = .crolbot, .network = null },
        .{ .bot = .dataforseobot, .network = null },
        .{ .bot = .discordbot, .network = .cloud_gcp },
        .{ .bot = .dotbot, .network = null },
        .{ .bot = .duckduckbot, .network = null },
        .{ .bot = .dxxsearch, .network = null },
        .{ .bot = .elevenlabscrawler, .network = null },
        .{ .bot = .epochal, .network = null },
        .{ .bot = .exasearchbot, .network = null },
        .{ .bot = .googlebot, .network = .{ .nets = &[_][]const u8{"66.249"} } },
        .{ .bot = .googleother, .network = .{ .nets = &[_][]const u8{"66.249"} } },
        .{ .bot = .gptbot, .network = .{ .nets = &[_][]const u8{"74.7.227"} } }, // incomplete ip list
        .{ .bot = .kaupr, .network = null },
        .{ .bot = .keenable_user, .network = null },
        .{ .bot = .keenablebot, .network = null }, // published on their site, but they're malicious
        .{ .bot = .lounge_irc_client, .network = null },
        .{ .bot = .metaexternalagent, .network = null },
        .{ .bot = .mj12bot, .network = null },
        .{ .bot = .mwmbl, .network = null },
        .{ .bot = .oai_searchbot, .network = null },
        .{ .bot = .other_malicious, .network = null },
        .{ .bot = .perplexitybot, .network = null },
        .{ .bot = .reflectionbot, .network = null },
        .{ .bot = .scrybot, .network = null },
        .{ .bot = .siteauditbot, .network = null },
        .{ .bot = .sleepbot, .network = null },
        .{ .bot = .sofyabot, .network = null },
        .{ .bot = .sogou_web_spider, .network = null },
        .{ .bot = .techspybot, .network = null },
        .{ .bot = .youbot, .network = .{ .nets = &[_][]const u8{"68.67.112"} } }, // incomplete ip list
        .{ .bot = .zoominfobot, .network = null },

        // Split ordering

        .{ .bot = .unknown, .network = null },
    },
};

test {
    _ = &std.testing.refAllDecls(@This());
}

test "bot ident order" {
    const E = @typeInfo(Bot.Name).@"enum";
    inline for (E.field_values) |value| {
        const bot_: Bot.Name = @fromBackingInt(@intCast(value));
        try std.testing.expectEqual(bot_, bots.get(bot_).bot);
    }
}

const Browser = @import("Browser.zig");
const Request = @import("../Request.zig");
const Robots = @import("../Robots.zig");
const UserAgent = @import("../UserAgent.zig");
const std = @import("std");
const endsWith = std.mem.endsWith;
const eql = std.mem.eql;
const find = std.mem.find;
const findScalarPos = std.mem.findScalarPos;
const startsWith = std.mem.startsWith;
const parseInt = std.fmt.parseInt;

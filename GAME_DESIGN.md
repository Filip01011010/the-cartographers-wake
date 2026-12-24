            # The Cartographer's Wake — Game Design & Architecture Spec

            - **Era & Setting**: Third Drift Cycle — The Shifting Pale (Original Mythic World)
            - **Genre**: Stylized 3D Open-Zone Narrative RPG + Social Life-Simulation & Mystery Exploration (Android-First)
            - **Engine**: [Chronicle Engine](https://github.com/Filip01011010/chronicle-engine) `v0.1.0` (Zero-Dep Rust 5-Layer World-Graph Core + Godot 4.7.2-stable GL Compatibility)
            - **Android Package**: `com.chronicleengine.cartographer`

            ## Core Pillars
            - **Dual-Rhythm Mobile Play**: Rewarding both 5-minute daily check-ins (NPC chats, time-slot errands, rumor ripples, quick-save anywhere) and 30-minute deep dives (zone exploration, multi-clue lore mysteries, faction crises).
            - **Ethical Monetization**: Zero forced interstitials, zero pay-to-win, zero energy walls; strictly optional rewarded convenience ads capped at 2/day + cheap **\$1.99–\$2.99 Remove Ads Forever** IAP + future full Region Expansion Chapters.
            - **Visual Identity**: Painterly wind-swept cliffs, gleaming white salt flats, modular timber-and-canvas kite-wagons, warm lantern light against vast mineral horizons.
            - **Theme-Specific Choices**: Nomadic diplomacy, publishing honest vs. monopolized drift charts, deciding which towns connect before seasonal tectonic separation.

            ## World-Graph Configuration (`world/world.json`)
            - **Custom Multi-Axis Social Stats**: `trust, respect, warmth, wayfinder_renown, debt`
            - **Enabled Tier-3 Mechanics Modules**: `Mod_Kite_Caravan, Mod_Live_Cartography, Mod_Tectonic_Drift, Mod_Camp_Crafting`
            - **Starter Cast**:
            - **Guildmaster Alden** (`guildmaster_alden`) — *Chief Cartographer* (chart_guild): Meticulous mapmaker whose brass instruments never lie—even when his published almanacs do.
- **Mira of the Kite-Sails** (`caravan_leader_mira`) — *Northern Caravan Captain* (rim_caravans): Wind-scarred navigator leading forty modular timber wagons across seasonal crossings.
- **Salt-Baron Korra** (`baron_korra`) — *Southern Bridge Magnate* (salt_barons): Shrewd magnate profiting whenever drifting continents narrow down to a single toll bridge.

            ## Signature Silent Lore-Triggered Quests (Zero Dialogue Required)
            - **Rising of the Sunken Causeway** (`silent_wayfinder_causeway`, lore `wayfinder_causeway_legend`): Remembering the salt-nomad ballad, you tuck the Northern Rim hearth-stone beneath the Southern Salt-Cairn during the Autumn Drift. Deep mineral counterweights groan—and a gleaming stone causeway rises out of the sea, shattering the toll monopoly!

            ## Seeded Dormant Plot Twist
            - **The Nine Stolen Days** (`twist_forged_almanac`, hidden edge `guildmaster_alden -> baron_korra`): Before the entire timber-dock, the unedited copper ephemeris is held up to the wind-lamps: revered Guildmaster Alden has been secretly partnering with Salt-Baron Korra, falsifying the continent charts to trap caravans behind Korra's toll gates!

            ## Next Production Milestones
            1. Build 3D Northern Rim Timber-Dock, Southern Salt-Cairn Flats, Guild Chart-House, and rising Basalt Wayfinder Causeway.
2. Implement interactive brass-sextant Cartography UI (`ModLiveCartography`) and seasonal Continent Drift adjacency system.
3. Expand townsfolk & kite-caravan NPCs who physically meet and form new social edges during seasonal continent conjunctions.
4. Author 8+ folk-song & migration-custom silent lore triggers across drifting islands.

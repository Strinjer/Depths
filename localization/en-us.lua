return {
    misc = {
        dictionary = {
            strnjr_sacrificed = "Sacrificed!"
        }
    },
    descriptions = {
        Back = {
            b_strnjr_deep = {
                name = "Deep Deck",
                text = {
                    "Start run with",
                    "{C:attention,T:v_strnjr_snowball}#1#{},",
                    "{C:attention,T:v_strnjr_showstopper}#2#{},",
                    "and {C:attention,T:v_strnjr_cinema}#3#",
                    "Winning Ante is {C:red}NOT{} Ante 8",
                },
            },
        },
        Joker = {
            j_strnjr_joker1 = {
                name = 'joker1',
                text = {
                    '{C:chips}+#1#{} chips'
                }
            },
            j_strnjr_cake = {
                name = "Cake",
                text = {
                    "{X:mult,C:white} X#1# {} Mult,",
                    "loses {X:mult,C:white} X#2# {} Mult",
                    "when {C:attention}Ace{} is scored",
                    "Amount lost doubles each time"
                }
            },
            j_strnjr_disciple = {
                name = "Disciple",
                text = {
                    "{C:mult}+#4#{} Mult and",
                    "{C:green}#2# in #3#{} chance this",
                    "card is sacrificed each",
                    "time any {C:attention}Consumable{} is used",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
                }
            },
            j_strnjr_deity = {
                name = "Deity",
                text = {
                    "{X:mult,C:white} X#1#e#2# {} Mult",
                    "Exponent is equal to total",
                    "{C:mult}Mult{} given by Disciples",
                },
            },
            j_ramen = {
                name = "Ramen",
                text = {
                    "{X:mult,C:white} X#1# {} Mult,",
                    "loses {X:mult,C:white} X#2# {} Mult",
                    "per {C:attention}card{} discarded",
                }
            },
            j_popcorn = {
                name = "Popcorn",
                text = {
                    "{C:mult}+#1#{} Mult",
                    "{C:mult}-#2#{} Mult per",
                    "round played",
                }
            }
        },
        Voucher = {
            v_strnjr_snowball = {
                name = "Snowball",
                text = {
                    "{C:attention}+#1#{} voucher slot",
                    "available in shop",
                },
            },
            v_strnjr_butterfly_effect = {
                name = "Butterfly Effect",
                text = {
                    "{C:attention}+#1#{} voucher slot",
                    "available in shop",
                },
            },
            v_strnjr_showstopper = {
                name = "Showstopper",
                text = {
                    "{C:attention}Joker{}, {C:tarot}Tarot{}, {C:planet}Planet{},",
                    "and {C:spectral}Spectral{} cards may",
                    "appear multiple times",
                },
            },
            v_strnjr_cinema = {
                name = "Cinema",
                text = {
                    "{C:voucher}Vouchers may appear",
                    "multiple times",
                },
            },
            v_seed_money = {
                name = "Seed Money",
                text = {
                    "Raise the cap on",
                    "interest earned in",
                    "each round by {C:money}$#1#{}",
                },
            },
            v_money_tree = {
                name = "Money Tree",
                text = {
                    "Raise the cap on",
                    "interest earned in",
                    "each round by {C:money}$#1#{}",
                },
            },
            v_clearance_sale = {
                name = "Clearance Sale",
                text = {
                    "Reduce cost of cards",
                    "and packs by {C:attention}#1#%{}",
                },
            },
            v_liquidation = {
                name = "Liquidation",
                text = {
                    "Reduce cost of cards",
                    "and packs by {C:attention}#1#%{}",
                },
                unlock = {
                    "Redeem at least",
                    "{C:attention}#1#{C:voucher} Voucher{} cards",
                    "in one run",
                },
            }
        },
        Spectral = {
            c_strnjr_constance = {
                name = "Constance",
                text = {
                    "Add an {C:C75985}Infinity Seal{}",
                    "to {C:attention}1{} selected",
                    "card or joker",
                }
            },
            c_strnjr_entanglement = {
                name = "Entangled",
                text = {
                    "Add a {C:7FF9FD}Synchronicity Seal{}",
                    "to {C:attention}1{} selected",
                    "card or joker",
                }
            },
            c_strnjr_whetstone = {
                name = "Whetstone",
                text = {
                    "Remove {C:attention}edition{} from",
                    "{C:attention}1{} selected",
                    "card or joker",
                }
            },
            c_deja_vu = {
                name = "Deja Vu",
                text = {
                    "Add a {C:red}Red Seal{}",
                    "to {C:attention}1{} selected",
                    "card or joker",
                },
            },
            c_medium = {
                name = "Medium",
                text = {
                    "Add a {C:purple}Purple Seal{}",
                    "to {C:attention}1{} selected",
                    "card or joker",
                },
            },
            c_talisman = {
                name = "Talisman",
                text = {
                    "Add a {C:attention}Gold Seal{}",
                    "to {C:attention}#1#{} selected",
                    "card or joker",
                },
            },
            c_trance = {
                name = "Trance",
                text = {
                    "Add a {C:blue}Blue Seal{}",
                    "to {C:attention}1{} selected",
                    "card or joker",
                }
            }
        },
        Tarot = {
            c_strnjr_lattice = {
                name = "Lattice",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card into a",
                    "{C:attention}#2# card",
                }
            }
        },
        Enhanced = {
            m_strnjr_crystal = {
                name = "Crystal",
                text = {
                    "{X:mult,C:white} X#1# {} Mult,",
                    "multiplied by {X:mult,C:white} #2#",
                    "when triggered",
                    "{C:green}#3# in #4#{} chance card is",
                    "destroyed when triggered",
                }
            }
        },
        Other = {
            strnjr_blue_seal = {
                name = "Blue Seal",
                text = {
                    "Creates the {C:planet}Planet{} card",
                    "for final played {C:attention}poker hand{}",
                    "of round",
                    "{C:inactive}(Must have room)",
                },
            },
            strnjr_infinity_sticker_seal = {
                name = "Infinity Seal",
                text = {
                    "Can't be sold",
                    "or destroyed",
                },
            },
            strnjr_infinity_seal = {
                name = "Infinity Seal",
                text = {
                    "Can't be sold,",
                    "destroyed, or overwritten",
                },
            },
            strnjr_gold_seal = {
                name = "Gold Seal",
                text = {
                    "Earn {C:money}$#1#{} when this",
                    "joker is triggered",
                },
            },
            strnjr_purple_seal = {
                name = "Purple Seal",
                text = {
                    "Creates a {C:tarot}Tarot{} card",
                    "when {C:attention}sold",
                    "{C:inactive}(Must have room)",
                },
            },
            strnjr_red_seal = {
                name = "Red Seal",
                text = {
                    "Retrigger this",
                    "joker {C:attention}1{} time",
                },
            },
            strnjr_synch_sticker_seal = {
                name = "Synchronicity Seal",
                text = {
                    "Triggers all other cards",
                    "with a {C:7FF9FD}Synchronicity Seal{}",
                    "when triggered during scoring",
                },
            }, 
            strnjr_synch_seal = {
                name = "Synchronicity Seal",
                text = {
                    "Triggers all other cards",
                    "with a {C:7FF9FD}Synchronicity Seal{}",
                    "when triggered during scoring",
                },
            },
        }
    }
}
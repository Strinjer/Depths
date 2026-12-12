SMODS.Back {
    key = "deep",
    pos = { x = 3, y = 4 },
    config = { vouchers = { 'v_strnjr_snowball', 'v_strnjr_showstopper', 'v_strnjr_cinema' } },
    unlocked = true,
    apply = function(self)
        G.GAME.win_ante = -8
    end,
    loc_vars = function(self, info_queue, back)
        return {
            vars = { localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[2], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[3], set = 'Voucher' }
            }
        }
    end,
}
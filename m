Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728082;
	b=KPuHZcDAmFC/FOL9IUGNgkIRre1+7b9vzAWgF3hMhHSTPC6wtwCH7SQXvZqtBEpAO0CC
	 FHOkuGNqmQF8avm4HoQWq1g0/sxXqIpCu4NA4B+ql6qYU9IVrVE3/OWWnXoWRjl36YWLf
	 zlVBWkAr/QdDI2S+ajUzG6ASR8guEES1i+zQ9n9mXShdwwPjZt2EBYEj1o0C/MhKg567r
	 6UriGZ3ti5/nztdYsP0ntfVtpqGp90gpCnoUzoBmgbiDo+RCxpl9C0aE8V2KDpfaHv1fY
	 /eagl4gs4qof9S9i4RnRu5Am+G08/vbbH5gONEvqAOyOcAu36dvo2j4T5Y/fh2iMSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=arz0uBtplqsb5sI1TSti4IlbbpzC51ipQvW63mZPIqE=;
	b=BH1VJqYzsQkfz7kfPlERAlak/SEDGUwhU+JC1B+SSL7U+5A60FwuaIL2NHkaSISJ8kke
	 Eyp/0lfqXmNFs5l/HaGHJaWqNxUyB7OxmKA3qjdnUpwiKHhz4TrrGpUwRWc7cbBprPIdb
	 TqXOmIqUXxRrg65c8UEFZDnWqhRq+2RSD4/rPakT8Je5wIwCgTrp68MIdJs9h65BpVaNH
	 PK4j961levgqigp368xPGdIL44cEHprUmpCRIm2To7p39pjCEE9fCHspMW0XP/q/0OJsB
	 7ddpXsFenoIQ3p281T/mIpccuuLQ9C1Uy7eNOffTPOxorvHuy6gqG2GtqLfdM4kYnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jridMZ5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F597606A6A6;
	Sun, 20 Dec 2026 00:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jridMZ5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A49F1F000DD;
	Sun, 20 Dec 2026 00:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728082;
	bh=arz0uBtplqsb5sI1TSti4IlbbpzC51ipQvW63mZPIqE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jridMZ5/hfDKWhhXAYPY896MHk3mBhJhP87n/1dOi7EqGpA1RHGEV6E+47JQNPXI1
	 ceayk9Fv0ovtpS6zN2bq+YSOD0n4qTWHA82NtmSW7PVdCyd8nmvSzeWvr68Q/xu0v2
	 Rx21NO7M/pKAlLXmsAYkAuZAs1kTf6l1W7aaVJnilv8Gn/Ka+vAf32hLZXZA5GaDus
	 sbGVAFsnFGt7Ua8D3NcEJ+9Z5o6ePmYoUUYRd4XhtXk10Oe8PKygzgjhid8KmczE6M
	 XmmFAgU1v2Y05aM4C1GCLjLE0o5MJ/uUURzQwKGUogSrkuch9rZY4elk2TpnTIMj7a
	 Fbc9uQcqEH/9g==
Subject: Re: [PATCH net-next v12 12/12] r8152: enable UPS for RTL8157 and
 RTL8159 QFN68
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:41 +0000
Message-ID: <179772808105.3147.11704027198139174827@kernel.org>
In-Reply-To: <20261218053749.45769-13-nic_swsd@realtek.com>
References: <20261218053749.45769-13-nic_swsd@realtek.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The stale USB firmware version left by a UPS power cut is
  handled only on the runtime-resume path.
- [Medium] A backup-restore timeout during runtime resume leaves the NIC
  permanently inaccessible, with no reset and no error returned.
- [Medium] The patch treats the RTL8157 (RTL_VER_16) backup-restore
  handshake differently on two paths.
- [Medium] In rtl8157_runtime_enable(tp, false), the PLA wake and WOL
  configuration is written before the chip leaves UPS mode and before…
- [Low] r8157_ups_en() clears a hardcoded USB_FW_USB_VER (0xcfd7) to
  force the USB MAC patch to be reapplied, but rtl8152_fw_mac_apply()…
- [Low] r8152: r8157_ups_en() duplicates r8159_wait_backup_restore() poll

--

r8152: enable UPS for RTL8157 and RTL8159 QFN68

This patch adds r8157_ups_en() and calls it from rtl8157_runtime_enable()
for RTL_VER_16 and RTL_VER_17_QFN68. That turns UPS on and off across
runtime suspend/resume. It also extends r8156_ups_flags() with per-speed
EEE flags and 5G/10G speed encodings, and on runtime resume after a power
cut it waits for backup-restore, clears USB_FW_USB_VER and reconfigures the
PHY.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 20402ab8d4caf..4d6772272d005 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -4390,6 +4428,55 @@ static void r8156_ups_en(struct r8152 *tp, bool enable)
>  	}
>  }
>  
> +static void r8157_ups_en(struct r8152 *tp, bool enable)
> +{
> +	u32 ocp_data;
> +	int ret;
> +
> +	if (enable) {

[ ... ]

> +	} else {
> +		ocp_byte_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT,
> +				  UPS_EN | USP_PREWAKE);
> +
> +		ocp_byte_clr_bits(tp, MCU_TYPE_USB, USB_MISC_2,
> +				  UPS_FORCE_PWR_DOWN);
> +
> +		if (ocp_read_word(tp, MCU_TYPE_USB, USB_MISC_0) & PCUT_STATUS) {
> +			ret = read_poll_timeout(ocp_read_word, ocp_data,
> +						test_bit(RTL8152_INACCESSIBLE,
> +							 &tp->flags) ||
> +						(ocp_data & BACKUP_RESTRORE),
> +						200, 20000, false, tp,
> +						MCU_TYPE_USB, USB_GPHY_CTRL);

[Severity: Low]
This open-codes the same sequence that r8159_wait_backup_restore()
already implements. It checks PCUT_STATUS in USB_MISC_0, then polls
USB_GPHY_CTRL for BACKUP_RESTRORE every 200 us for up to 20 ms.

The two copies have already drifted apart. The new one uses
read_poll_timeout() and bails out early when RTL8152_INACCESSIBLE is
set. r8159_wait_backup_restore() uses poll_timeout_us() and keeps
polling an unplugged device until the timeout expires. If either copy
is fixed or retuned later, the other is easy to miss.

Could r8157_ups_en() call r8159_wait_backup_restore() instead?
Moving the RTL8152_INACCESSIBLE check into the helper would give
r8157_init() the same early exit. Since the helper would then cover
RTL8157 as well as RTL8159, it may also want a more generic name.

The helper returns 0 when PCUT_STATUS is clear. r8157_ups_en() also
needs that bit to decide whether to clear USB_FW_USB_VER and rerun
hw_phy_cfg(). So either the PCUT_STATUS read stays here, or the helper
would need to report whether a power cut happened. Which would you
prefer?

[Severity: Medium]
Should this wait apply to RTL_VER_16? r8157_init() handles the same
PCUT_STATUS condition by waiting only on RTL_VER_17:

drivers/net/usb/r8152.c:r8157_init() {
    ...
	switch (tp->version) {
	case RTL_VER_17_QFN68:
	case RTL_VER_17_QFN100:
		if (r8159_wait_backup_restore(tp)) {
    ...
}

r8157_init() also enables the u2phy/u3phy backup patches (0xb99c BIT(0)
and 0xb9a2) only for RTL_VER_17.

The two paths can't both be right:

- If RTL8157 needs the wait, as the commit message says, init and
  reset_resume configure the PHY without it.
- If RTL8157 does not assert BACKUP_RESTRORE after a UPS power cut, every
  runtime resume after a power cut would time out here. The device would be
  left half-resumed and marked inaccessible.

Separately, this open-codes nearly the same poll as
r8159_wait_backup_restore(). Could that helper be reused here?

> +
> +			if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
> +				return;
> +
> +			if (ret) {
> +				rtl_set_inaccessible(tp);
> +				dev_err(&tp->intf->dev,
> +					"backup-restore timed out\n");
> +				return;
> +			}

[Severity: Medium]
Can a timeout here leave the interface unusable after a runtime resume?

By this point UPS_EN and UPS_FORCE_PWR_DOWN are cleared. hw_phy_cfg() and
rtl8152_set_speed() are skipped, and since r8157_ups_en() returns void the
error is not passed back.

rtl8152_runtime_resume() still returns 0, and rtl8152_resume() skips its
recovery reset for runtime resume:

drivers/net/usb/r8152.c:rtl8152_resume() {
    ...
	if (!runtime_resume && test_bit(RTL8152_INACCESSIBLE, &tp->flags))
		usb_reset_device(tp->udev);
    ...
}

Setting the flag directly also bypasses the usb_queue_reset_device()
recovery in r8152_control_msg(). For comparison, r8153b_ups_en() and
r8153c_ups_en() only log an autoload timeout and carry on reconfiguring.

The commit message acknowledges this and leaves recovery to a follow-up
series. However, this patch is what makes the path reachable on every
runtime resume after a power cut on RTL_VER_16 and RTL_VER_17_QFN68.
Should the recovery (or not marking the device inaccessible) come before
UPS is enabled?

> +
> +			/* clear USB fw_ver_reg */
> +			ocp_write_byte(tp, MCU_TYPE_USB, USB_FW_USB_VER, 0);

[Severity: Low]
This writes a hardcoded 0xcfd7. However, rtl8152_fw_mac_apply() decides
whether to skip the USB block using the register named in the firmware
file:

drivers/net/usb/r8152.c:rtl8152_fw_mac_apply() {
    ...
	fw_ver_reg = __le16_to_cpu(mac->fw_ver_reg);
	if (fw_ver_reg && ocp_read_byte(tp, MCU_TYPE_USB, fw_ver_reg) >= mac->fw_ver_data) {
    ...
}

For the RTL_VER_16/RTL_VER_17 USB blocks, rtl8152_is_fw_mac_ok() checks
fw_reg, bp_ba_addr, bp_en_addr, bp_start and bp_num. It never checks that
fw_ver_reg is USB_FW_USB_VER.

If a firmware image names a different fw_ver_reg, wouldn't the USB patch be
skipped again after a power cut, with 0 written to an unrelated register at
0xcfd7? The write also happens when no firmware is loaded.

Would it make sense to check fw_ver_reg against USB_FW_USB_VER in
rtl8152_is_fw_mac_ok(), or to clear the register named by the loaded
firmware?

> +
> +			tp->rtl_ops.hw_phy_cfg(tp);
> +
> +			rtl8152_set_speed(tp, tp->autoneg, tp->speed,
> +					  tp->duplex, tp->advertising);
> +		}
> +	}
> +}

[ ... ]

> @@ -4548,9 +4635,28 @@ static void rtl8157_runtime_enable(struct r8152 *tp, bool enable)

[ ... ]

>  	} else {
>  		r8153_queue_wake(tp, false);
>  		rtl_runtime_suspend_enable(tp, false);
> +
> +		switch (tp->version) {
> +		case RTL_VER_16:
> +		case RTL_VER_17_QFN68:
> +			r8157_ups_en(tp, false);
> +			break;

[Severity: Medium]
Should r8157_ups_en(tp, false) come before r8153_queue_wake() and
rtl_runtime_suspend_enable() here?

As written, several PLA writes happen before the chip leaves UPS mode and
before backup-restore finishes:

- UPCOMING_RUNTIME_D3, LINK_CHG_EVENT and LINK_CHANGE_FLAG are cleared.
- The saved WOL options are restored.
- LINK_OFF_WAKE_EN is cleared.

The other UPS-capable families disable UPS first:

drivers/net/usb/r8152.c:rtl8153b_runtime_enable() {
    ...
	} else {
		r8153b_ups_en(tp, false);
		r8153_queue_wake(tp, false);
		rtl_runtime_suspend_enable(tp, false);
    ...
}

After a power cut, r8153b_ups_en() and r8153c_ups_en() also call
wait_autoload_done() before reconfiguring. The power-cut branch in
r8157_ups_en() has no autoload wait.

If autoload or backup-restore rewrites these PLA registers after the
driver's writes, could the device be left with WAKE_ANY, LINK_OFF_WAKE_EN
and UPCOMING_RUNTIME_D3 set while the driver treats it as active?

> +		default:
> +			break;
> +		}
> +

[ ... ]

> @@ -8961,7 +9067,7 @@ static void r8157_init(struct r8152 *tp)
>  	ocp_write_word(tp, MCU_TYPE_USB, USB_U1U2_TIMER, 500);
>  
>  	r8157_power_cut_en(tp, false);
> -	r8156_ups_en(tp, false);
> +	r8157_ups_en(tp, false);

[Severity: Medium]
r8157_power_cut_en(tp, false) clears PCUT_STATUS just before this call:

drivers/net/usb/r8152.c:r8157_power_cut_en() {
    ...
	} else {
		ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT, PWR_EN);
		ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_MISC_0, PCUT_STATUS);
    ...
}

So the power-cut branch in r8157_ups_en() can never run from init, and
USB_FW_USB_VER is never cleared on this path. The commit message says the
backup-restore wait does not run at init, but the version clear is skipped
as well.

Suppose the device was runtime suspended with UPS, lost power, and then
comes back through reset_resume. One example is a system resume where the
host controller was reset but the adapter kept VBUS:

rtl8152_reset_resume()
  r8157_init()
  hw_phy_work
    r8157_hw_phy_cfg()
      rtl8152_apply_firmware()
        rtl8152_fw_mac_apply()

Wouldn't rtl8152_fw_mac_apply() still see the stale USB version as current
and skip the lost USB patch? This assumes the version register survives
the port reset and the SW reset in r8157_init(). The commit message says
it survives a full power cut.

On the same path, r8157_init() waits for backup-restore only on
RTL_VER_17_QFN68 and RTL_VER_17_QFN100. The commit message says RTL8157
also needs this wait after a power cut. Does RTL_VER_16 need it here too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065612;
	b=v0r994xeuRqz+seAQZ65mUursb5DWV2eOzNkryzk+fxOMBCMHyT6c/3wCWWTt7gAM0uO
	 2WJx8zLyvM8+b0Dq1Z+Pf0ih+jM3R8abJkiqZIaU3G8pRs4ShqSjondzh1C6+/AbGL5m+
	 pLrGd6lHFvZyNFlMpCWaV1pfVC0vtwoo3kL61Njgmh7TiU3XbdkqwaP2WOzAqGs3VB+18
	 JaqP1QXkZST3Sg0g/1nLUC3ZCiGKAy5nGFVSpzQDiLBr+ZOELJY8y9ySdFoW+Bvc7b5Xm
	 Td62NoyDJXmXRmuFRJU67aheZxeMZdZJaS95bskj4FYUTJ3BQg++fca+1/NLCD5Wyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065612;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ULn0PJ6U28veoS4fR4gcmtzNGxp0KA3vjldcvjW51uo=;
	b=PdSCxUfqSucSQy6nRNNKeKLGC+xNm87MUtzGO2qvD76N/G5+1stlab7b3a7cpMehZ6Jp
	 oiyh8T7b1g/yb09CO3T0M6h4SuNTIhDhPiEiNyz0bg+JwNfxGTBJh41xKVGbOxEq6O/aH
	 sI8C1ykEMxMGplx65DmnTE34SQ41ODWn7jD5+b8ciJX/3XpbVYSEocNq4fWHEPBfG+J7R
	 +mqeaKjehll7HI+z0Z/9I9MCD+cLZ/jhpWcZaCN/+NcqCQ/80IBhV4I7yksHCXrctzVBC
	 1GCIdk7zH4X/ln1uy3IXC7UQglWzmCICtIz02rbZzlSzAqrKQGaFsiXRxdw1WbkWocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSZYOA7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A78760A3807;
	Sat, 12 Dec 2026 08:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSZYOA7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859B01F01564;
	Sat, 12 Dec 2026 08:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065612;
	bh=ULn0PJ6U28veoS4fR4gcmtzNGxp0KA3vjldcvjW51uo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PSZYOA7Vf2pkOnpTU4g/zdk2Xo/QuXNNGdlQjg+KM++QpDRjvaEpMlDIdImZEun9E
	 wvNVnJLB7671jFXhiO9p36CtYmYcY5P5BzejZPLUBo7NodkZXton193n3EXsO5TsUM
	 q8C+UnmIwPCckdHwa3Qt/wPJKTZX6XH+vbWsnkoxjmz8zEJec/6c3m2/rLilzksBWG
	 V2lV20X+dgCZJIFvBT9l8KLUggOqJRfEGKfLmB6974MJEOSvP8R36FPg6b+I1PkqTS
	 o+mL9Wv3X+roTBPEieomLhBRDCu9ErgOvjXqbJPbOXM6BPQv/dxZrn3D+QKAUvLurA
	 iJckxs2TMO5tA==
Subject: Re: [PATCH net-next v11 12/12] r8152: enable UPS for RTL8157 and
 RTL8159 QFN68
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:31 +0000
Message-ID: <179706561103.3148.7511741310555430209@kernel.org>
In-Reply-To: <20261208072343.2411-13-nic_swsd@realtek.com>
References: <20261208072343.2411-13-nic_swsd@realtek.com>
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

- [Medium] The power-cut recovery in r8157_ups_en(tp, false) only runs
  from runtime resume.
- [Medium] On runtime resume of RTL_VER_16/RTL_VER_17_QFN68, if the
  backup-restore poll in r8157_ups_en(tp, false) times out (20 ms) after…
- [Medium] In the resume branch of rtl8157_runtime_enable(false),
  r8153_queue_wake(tp, false) and rtl_runtime_suspend_enable(tp, false)…
- [Medium] After a UPS power cut, r8157_ups_en(tp, false) polls only
  USB_GPHY_CTRL.BACKUP_RESTRORE and then clears the USB version and…
- [Low] r8157_ups_en() clears the USB firmware version through a fixed
  register, `ocp_write_byte(tp, MCU_TYPE_USB, USB_FW_USB_VER /* 0xcfd7…
- [Low] r8152: r8157_ups_en() duplicates BACKUP_RESTRORE poll helper

--

r8152: enable UPS for RTL8157 and RTL8159 QFN68

This commit adds r8157_ups_en() and calls it from rtl8157_runtime_enable()
so RTL8157 and RTL8159 QFN68 use UPS on runtime suspend and resume. It
extends r8156_ups_flags() with per-speed EEE flags and the 5G/10G speed
encodings. It also clears the USB firmware version register after a power
cut so the USB patch gets reapplied.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 510f1947450a2..e36d22b70afbe 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -4496,6 +4534,58 @@ static void r8156_ups_en(struct r8152 *tp, bool enable)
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
> +		ocp_data = ocp_read_word(tp, MCU_TYPE_USB, USB_MISC_0);
> +		if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
> +			return;
> +
> +		if (ocp_data & PCUT_STATUS) {
> +			ret = read_poll_timeout(ocp_read_word, ocp_data,
> +						test_bit(RTL8152_INACCESSIBLE,
> +							 &tp->flags) ||
> +						(ocp_data & BACKUP_RESTRORE),
> +						200, 20000, false, tp,
> +						MCU_TYPE_USB, USB_GPHY_CTRL);

[Severity: Low]
This open-codes the sequence that r8159_wait_backup_restore() already
implements. Both read USB_MISC_0 and check PCUT_STATUS, then poll
USB_GPHY_CTRL for BACKUP_RESTRORE every 200 us for up to 20 ms.

The two copies have already drifted apart. This one uses
read_poll_timeout() and stops early once RTL8152_INACCESSIBLE is set,
then returns quietly. r8159_wait_backup_restore() uses
poll_timeout_us() and never looks at RTL8152_INACCESSIBLE. As a
result, r8157_init() can report "init failed, backup-restore timed
out" in a case where r8157_ups_en() would just return silently.
Which behaviour is the intended one?

Could both r8157_init() and r8157_ups_en() use a single helper?
r8157_ups_en() needs to know whether a power cut happened at all,
because it only reapplies the firmware and PHY settings in that case.
Today r8159_wait_backup_restore() returns 0 both when there was no
power cut and when the restore finished. A shared helper would need
to tell those two cases apart. It could return a positive value for
"restored", or the PCUT_STATUS check could move into the callers.
The RTL8152_INACCESSIBLE handling would then live in one place, and
the two paths would stop diverging.

[Severity: Medium]
After a UPS power cut, this only waits for BACKUP_RESTRORE in
USB_GPHY_CTRL. It then goes on to reapply the firmware and the PHY
settings. Should it also call wait_autoload_done() here?

The existing recovery in r8153b_ups_en() waits for autoload as soon as it
sees PCUT_STATUS:

drivers/net/usb/r8152.c:r8153b_ups_en() {
    ...
		if (ocp_read_word(tp, MCU_TYPE_USB, USB_MISC_0) & PCUT_STATUS) {
			if (wait_autoload_done(tp))
				return;

			tp->rtl_ops.hw_phy_cfg(tp);
    ...
}

r8153c_ups_en() does the same. r8157_init() also calls
wait_autoload_done() before r8159_wait_backup_restore(). By contrast,
r8157_hw_phy_cfg() and r8159_hw_phy_cfg() only call
r8156b_wait_loading_flash(), which checks GPHY_PATCH_DONE and not
AUTOLOAD_DONE.

r8156_ups_en() also skips this wait. However, r8156_ups_en() is only ever
called with enable == false, so its recovery path has not been exercised
after a real UPS power cut.

The commit message says the power cut also clears the PLA patch and
version. If autoload is still running when rtl8152_apply_firmware() and
the PHY setup run, could the chip's own autoload overwrite what the driver
just programmed?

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
If this poll times out during runtime resume, the device is marked
inaccessible and the function returns without reconfiguring the PHY. Is
there anything that recovers the interface after that?

The call chain is:

rtl8152_resume()
  rtl8152_runtime_resume()
    tp->rtl_ops.autosuspend_en(tp, false)
      rtl8157_runtime_enable(tp, false)
        r8157_ups_en(tp, false)
          rtl_set_inaccessible(tp)

rtl8152_runtime_resume() still returns 0, and rtl8152_resume() skips its
reset for runtime resume:

	if (!runtime_resume && test_bit(RTL8152_INACCESSIBLE, &tp->flags))
		usb_reset_device(tp->udev);

Once RTL8152_INACCESSIBLE is set, the register accessors return early. That
means the usb_queue_reset_device() path for register access failures is
never reached either.

The commit message acknowledges this ("During runtime resume the interface
then stays unusable until a replug or an unrelated reset") and leaves the
recovery to a follow-up series. Before this patch UPS was never enabled on
these chips, so this dead end in runtime resume did not exist.

Could the recovery land together with enabling UPS, instead of in a
follow-up?

> +
> +			/* clear USB fw_ver_reg */
> +			ocp_write_byte(tp, MCU_TYPE_USB, USB_FW_USB_VER, 0);

[Severity: Low]
This clears a fixed register (0xcfd7). However, rtl8152_fw_mac_apply()
decides whether to skip the USB block by reading whatever register the
firmware file names in fw_ver_reg:

	fw_ver_reg = __le16_to_cpu(mac->fw_ver_reg);
	if (fw_ver_reg && ocp_read_byte(tp, MCU_TYPE_USB, fw_ver_reg) >= mac->fw_ver_data) {

For RTL_VER_16/17, rtl8152_is_fw_mac_ok() checks fw_reg, bp_ba_addr,
bp_en_addr, bp_start and bp_num, but not fw_ver_reg. Nothing ties
USB_FW_USB_VER to the register that is actually compared.

If rtl_nic/rtl8157-1.fw or rtl_nic/rtl8159-1.fw keeps the USB version
somewhere else, would the lost USB patch still be skipped, with 0 written
to an unrelated USB MCU register?

Could this clear use the fw_ver_reg from the parsed USB block instead? Or
could rtl8152_is_fw_mac_ok() require fw_ver_reg == USB_FW_USB_VER for
these chips?

> +
> +			tp->rtl_ops.hw_phy_cfg(tp);
> +
> +			rtl8152_set_speed(tp, tp->autoneg, tp->speed,
> +					  tp->duplex, tp->advertising);
> +		}
> +	}
> +}

[ ... ]

> @@ -4654,9 +4744,28 @@ static void rtl8157_runtime_enable(struct r8152 *tp, bool enable)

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
> +		default:
> +			break;
> +		}
> +

[Severity: Medium]
In this resume branch, r8153_queue_wake() and rtl_runtime_suspend_enable()
write several PLA registers: PLA_INDICATE_FALG, PLA_SUSPEND_FLAG,
PLA_EXTRA_STATUS, PLA_CRWECR, PLA_CONFIG34 and the WoL registers. Only
after that does r8157_ups_en(tp, false) clear UPS_EN, detect the power cut
and wait for BACKUP_RESTRORE.

Is this order intended? The other UPS capable chips disable UPS first:

drivers/net/usb/r8152.c:rtl8153b_runtime_enable() {
    ...
	} else {
		r8153b_ups_en(tp, false);
		r8153_queue_wake(tp, false);
		rtl_runtime_suspend_enable(tp, false);
    ...
}

rtl8153c_runtime_enable() uses the same order.

Suppose the restore after a power cut brings back the PLA state from
before suspend. Could the suspend-time values (UPCOMING_RUNTIME_D3,
LINK_OFF_WAKE_EN, WAKE_ANY) then override the resume settings? Could the
user's saved_wolopts be lost?

[ ... ]

> @@ -9143,7 +9252,7 @@ static void r8157_init(struct r8152 *tp)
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

So the "if (ocp_data & PCUT_STATUS)" branch in r8157_ups_en() can never
run from r8157_init(). Does replacing r8156_ups_en() with r8157_ups_en()
here change anything?

UPS power cuts can now happen during runtime suspend on RTL_VER_16 and
RTL_VER_17_QFN68. What happens if the USB core takes the reset_resume path
after one?

rtl8152_reset_resume()
  r8157_init()             <- PCUT_STATUS cleared, USB_FW_USB_VER untouched
  hw_phy_work
    r8157_hw_phy_cfg() / r8159_hw_phy_cfg()
      rtl8152_apply_firmware()
        rtl8152_fw_mac_apply()  <- USB version looks current, block skipped

Neither hw_phy_cfg variant clears USB_FW_USB_VER, and both clear
PCUT_STATUS themselves. Would the USB MCU patch stay unapplied while the
version register says it is installed? That is the failure the commit
message describes.

r8157_init() also calls r8159_wait_backup_restore() only for
RTL_VER_17_QFN68 and RTL_VER_17_QFN100. On this path, does RTL_VER_16 skip
the backup-restore wait that the commit message says RTL8157 now needs?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com

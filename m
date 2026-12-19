Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658729;
	b=kBSQ+hLucRyYwokNGqPEecDGVvq59PBYSeNYEh4OnfDQQSHsF0VfVii/RMzYjG+Ip+ER
	 Yve/J++DXjAxBkPw9SVDDad5t+PgwKgC/Ws2XiRlGRXNI9wlEZyTRO7ldPqYU1/ToT3iW
	 LoORlu2QapLEJz7sTeVenvQHn4SS0GtyCKLfrd1kxsN+xRyNH7kIJHPGkW8aEv6GdddOp
	 0u/5Wg1J4nNdyoRBxQaKAJAQJ+qRiIvYwmnFzZHB40ZifUb0l9AOTo7MZm6hxv/40qK9S
	 uBv4qFakaCLXPw4UjiP7Z8DS+99Ovn/8+IMnEkjp/zc+zCDRZ2RbKyyaZvaQd/yxbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s/WlsaIJ7MuvqBpYbiOe6snCDIVUtOqgseXlidRTTSI=;
	b=KM6Nmfnqb6Mn1uBDUVnsCzJvU1DChId1R9Fm7b+M/ZAI2EawmWTq/x5uXqpixWSocxNT
	 l3GIntcHE75WHnE6iBz3VPmf4LTMdd/IbstGLpyyiu2kPzrdAJIITGEwnzTYxnCrlMuYL
	 8qJISFC4hwJsDDh7gcAMpKDgaseVHSbCbAyosWt9jGgKJyz5ZqkZr5Z9a3cF2MaU4dW/U
	 WcAmo1X1xV/gmm0ULcYWs5dw6cjeo7FVmkUYM7XO7RhznOREkuIiRTxp/pI7TeWrGSiqb
	 11iNSaPlyhHq0/0Ux/oSpRMLeN+guF2ffp88E8p0z4nojnbcU5zEEYZ4ZXGplNgJQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KW4S7WtB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A86E606A681
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KW4S7WtB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546A01F000D9;
	Sat, 19 Dec 2026 05:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658729;
	bh=s/WlsaIJ7MuvqBpYbiOe6snCDIVUtOqgseXlidRTTSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KW4S7WtBUtonhPqtVXAMAWfD0RFRbu2ZUCtkvY3P8mCNropMNWgjIlEfcsyMD034R
	 DgNmfgUmTtXzHCOB+9MCgL33tcxBdKu+/ZwadnuN8lZfiluXXtlpxFAQbgBAtCbJGY
	 5p5U64vZiHSOaF+r80F8yr3ayRCug7L5oJYNs5NeKAgEVI57rxRdInk9zj8LEt8n4c
	 aAy7w3nJfkUL5HR52Lm780kk/a5W2Jnfkes8B+sMZLNJgkAGG/iK5o8kca9/BHfPox
	 fsG0DygMzHW5dGb5CEbHfYxp7oEOGTN1IQnUelZQ+YJjKxCX5gM0fzLyt8HlVIgeMv
	 ML5todanSP9zQ==
Message-ID: <sashiko-outbox-279058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 12/12] r8152: enable UPS for RTL8157 and
 RTL8159 QFN68
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218053749.45769-13-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
 <20261218053749.45769-13-nic_swsd@realtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:38:48 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] r8152: r8157_init() skips USB_FW_USB_VER clear and RTL_VER_16
  restore wait
- [Medium] r8152: unrecoverable RTL8152_INACCESSIBLE latch in
  r8157_ups_en()
- [Medium] r8152: rtl8157_runtime_enable() writes PLA registers before
  r8157_ups_en()
- [Medium] r8152: inconsistent BACKUP_RESTRORE wait for RTL8157 in
  r8157_ups_en()
- [Low] r8152: missing RTL8152_INACCESSIBLE guard in r8157_ups_en()
- [Low] r8152: r8157_ups_en() duplicates r8159_wait_backup_restore()
  poll
- [Low] r8152: r8157_ups_en() clears hardcoded USB_FW_USB_VER instead of
  fw_ver_reg
--

commit edf36509a58ff9109546a99015528c2ec370ca72
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: enable UPS for RTL8157 and RTL8159 QFN68

This commit adds r8157_ups_en() and enables UPS on runtime suspend and
resume for RTL8157 (RTL_VER_16) and RTL8159 QFN68 (RTL_VER_17_QFN68).
It also extends r8156_ups_flags() with per-speed EEE flags and 5G/10G
speed entries, and switches r8157_init() to call r8157_ups_en(tp, false).

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 20402ab8d4caf..4d6772272d005 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -4390,6 +4428,55 @@ static void r8156_ups_en(struct r8152 *tp, bool en=
able)
>  	}
>  }
> =20
> +static void r8157_ups_en(struct r8152 *tp, bool enable)
> +{

[ ... ]

> +		if (ocp_read_word(tp, MCU_TYPE_USB, USB_MISC_0) & PCUT_STATUS) {

[Severity: Low]
As reported by Jakub Kicinski on v7 [1], can this check test uninitialized
stack bytes when RTL8152_INACCESSIBLE is already set?

generic_ocp_read() returns -ENODEV without writing to the caller's buffer
when RTL8152_INACCESSIBLE is set, and ocp_read_word() ignores that return
value and returns its uninitialized stack variable.  Even if the USB_MISC_0
read itself fails and sets RTL8152_INACCESSIBLE, get_registers() fills the
buffer with 0xff so the branch is taken and read_poll_timeout() reads
uninitialized stack bytes on the first USB_GPHY_CTRL read.  Checking
RTL8152_INACCESSIBLE before reading USB_MISC_0 and before entering
read_poll_timeout() would avoid this.

> +			ret =3D read_poll_timeout(ocp_read_word, ocp_data,
> +						test_bit(RTL8152_INACCESSIBLE,
> +							 &tp->flags) ||
> +						(ocp_data & BACKUP_RESTRORE),
> +						200, 20000, false, tp,
> +						MCU_TYPE_USB, USB_GPHY_CTRL);

[Severity: Low]
Does this open-code the same PCUT_STATUS check and 200 us / 20 ms
BACKUP_RESTRORE poll already implemented in r8159_wait_backup_restore()?

The two copies have already diverged in how they handle
RTL8152_INACCESSIBLE, since r8159_wait_backup_restore() does not abort
early when the flag is set.  Sharing a single helper would keep both
paths consistent.

[Severity: Medium]
Should RTL8157 (RTL_VER_16) wait for BACKUP_RESTRORE here?

r8157_init() restricts r8159_wait_backup_restore() and the u2phy/u3phy
backup-restore patch writes to RTL_VER_17_QFN68 and RTL_VER_17_QFN100, and
commit "r8152: split r8156_init by generation and factor out
wait_autoload_done" describes that wait as RTL8159-only.  If RTL8157 does
not assert BACKUP_RESTRORE after a UPS power cut (or when optional PHY
speed-up firmware is absent), every runtime resume after a power cut will
time out here and latch RTL8152_INACCESSIBLE; conversely, if RTL8157 does
need the wait, r8157_init() is missing it on reset-resume.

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
As reported by Jakub Kicinski on v7 [1], can this timeout leave the
interface permanently unusable after a runtime resume?

Because rtl8152_resume() skips usb_reset_device() on runtime resume and
r8152_control_msg() short-circuits once RTL8152_INACCESSIBLE is set,
nothing ever queues a USB reset.  In addition, rtl8157_runtime_enable()
and rtl8152_runtime_resume() continue running after the flag is latched:
r8157_u2p3en() -> wait_cmd_ready() and rtl8152_get_speed() read
uninitialized stack bytes from ocp_read_word(), and if carrier stays up,
rtl8152_start_xmit() can queue TX skbs into tp->tx_queue without bound
because bottom_half() bails out on RTL8152_INACCESSIBLE so tp->tx_free
never empties.

> +
> +			/* clear USB fw_ver_reg */
> +			ocp_write_byte(tp, MCU_TYPE_USB, USB_FW_USB_VER, 0);

[Severity: Low]
Should this clear the fw_ver_reg declared by the loaded RTL_FW_USB block,
or validate mac->fw_ver_reg =3D=3D USB_FW_USB_VER in rtl8152_is_fw_mac_ok()?

rtl8152_fw_mac_apply() uses mac->fw_ver_reg from the firmware header
rather than USB_FW_USB_VER, and rtl8152_is_fw_mac_ok() does not check that
they match.  If a firmware image uses a different version register, this
writes 0 to the wrong address and leaves the real version register set so
the lost USB patch is skipped.

[ ... ]

> @@ -4548,9 +4635,28 @@ static void rtl8157_runtime_enable(struct r8152 *t=
p, bool enable)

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

[Severity: Medium]
Should r8157_ups_en(tp, false) run before r8153_queue_wake(tp, false) and
rtl_runtime_suspend_enable(tp, false)?

Here PLA wake, link-change, and WoL registers are updated while UPS bits
are still set and before r8157_ups_en() waits for BACKUP_RESTRORE, reloads
the PLA patch, and resets the PHY via rtl8152_set_speed().  That risks
racing with hardware backup-restore and leaves post-PHY-reset link-change
flags uncleared; rtl8153b_runtime_enable(), rtl8153c_runtime_enable(), and
r8157_init() all disable UPS first.

[ ... ]

> @@ -8961,7 +9067,7 @@ static void r8157_init(struct r8152 *tp)
>  	ocp_write_word(tp, MCU_TYPE_USB, USB_U1U2_TIMER, 500);
> =20
>  	r8157_power_cut_en(tp, false);
> -	r8156_ups_en(tp, false);
> +	r8157_ups_en(tp, false);

[Severity: Medium]
Does r8157_power_cut_en(tp, false) prevent r8157_ups_en(tp, false) from
clearing USB_FW_USB_VER after a UPS power cut?

r8157_power_cut_en(tp, false) unconditionally clears PCUT_STATUS right
before r8157_ups_en(tp, false) checks it, and r8157_ups_en() is the only
place that clears USB_FW_USB_VER.  When waking from a UPS power cut via
rtl8152_reset_resume() -> r8157_init(), hw_phy_work later runs
rtl8152_fw_mac_apply(), sees the surviving USB_FW_USB_VER, and skips
reapplying the lost USB firmware patch.

In addition, r8157_init() only calls r8159_wait_backup_restore() for
RTL_VER_17_QFN68 and RTL_VER_17_QFN100, so RTL_VER_16 skips waiting for
BACKUP_RESTRORE before accessing PHY registers in r8157_init().

[1] https://lore.kernel.org/r/20261021005214.1255071-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218053749.4576=
9-1-nic_swsd@realtek.com?part=3D12

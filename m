Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801065;
	b=k0X9KoDCYUUNJJNCH9xGQ8+1yJ4WNceMCg70MXxJG7WoQHGEoAxCK2TdGijbiWu74t+5
	 v899A9P5y4knd9YNstbljdLtpw5AJsdSR+zxrCxubeGdbrxAQOr0cz5CXBC92Cuq/rDiN
	 U2ZIxrmaPM8J++dsuvCjF5tDUGyrSLqrQYcC2QxJBJ3BjmiZYPz0CqyG5gZvwrxR5FUYv
	 k3wvENg/V5D5UtPrYeh5bAIv2L9RS/XM3sKWeLqoC330h3oLMe1mdoTQ2LkY0bmihiP+V
	 1rHleLSRmooOmBFU+FuIKK5qW7f7T4WQw9D7Xtmk6DegJpZen6OjvBFC68VClXHWGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNyhyjUcCJnuTLwZuvST2Rs0ix0S2gHQYcUR6Lb0YOo=;
	b=gdXnLfp08TEW20wHTZ7GBybgkzskPQBq8oOS2a5V2EwrrCr2r+Pu/X6mCYiGjZY+Ia8C
	 IJlhNzB7asSYuMStCagDxrBprzQBjr/elvN2exfi2vtSKuI7soye9UFqn/brMFGMDHjp5
	 j5Tyxe97tMMoh/2MPk8hYauGmsdd+mc71TBMCjI7S8JQM/HpeBjzqgy2844INbze8HjIo
	 dY2M3JulrC2Ps8PqGqHensAn987Z06pKqd0etY06Nv/ktMzPkqTeYizPgp0oWsZgwg85i
	 AGbAimhw0EDcVFdI2730qAVTh9zA7bB7jClnBL3GpDJiBc5KSu3qMLAolsAgz+4kH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yt/ijeIM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88CB606A33A
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yt/ijeIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8248D1F00936;
	Wed,  9 Dec 2026 07:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801065;
	bh=UNyhyjUcCJnuTLwZuvST2Rs0ix0S2gHQYcUR6Lb0YOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yt/ijeIMzsDDUMDK8XoqYkTwPtoDXl4hdmVIR12jwseAeThQqJqRg31V6kqH33Hj0
	 1VeBDZHPOPepjZsC/ph16yRZAgfV3q0AzHgGpqGCDNuysyW+mB9902tpSeZGcDgR7H
	 AczTUWHl/q35+V/Y5qWu4hKBp6EW+03wvgVEuX/dp5U/OY0rPhyIXTIWHmnUpKGz02
	 RO2qTgMOMblVgbdbOH/qpOWnSEMhmul3o7NK+RYQijCZF1EyJh21TcWCHH0sOJVC9Q
	 GVI7Mi6vbvkvv4zBxJNlGpbFwrizv7gF3hy3B9k5whCEKFbZ99Vm8pDz3Z9YdpBDII
	 s5sGNO4eKT/Mg==
Message-ID: <sashiko-outbox-258229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v11 12/12] r8152: enable UPS for RTL8157 and
 RTL8159 QFN68
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208072343.2411-13-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
 <20261208072343.2411-13-nic_swsd@realtek.com>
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
Date: Wed, 09 Dec 2026 07:24:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] r8152: r8157_init() clears PCUT_STATUS before r8157_ups_en()
  checks it
- [Medium] r8152: rtl8157_runtime_enable() writes PLA registers before
  r8157_ups_en()
- [Medium] r8152: unrecoverable RTL8152_INACCESSIBLE latch in
  r8157_ups_en()
- [Medium] r8152: r8157_ups_en() polls BACKUP_RESTRORE unconditionally
  on RTL8157
- [Low] r8152: r8157_ups_en() duplicates BACKUP_RESTRORE poll helper
--

commit eab86b753e4547e4ac327511843a2839ce3feff7
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: enable UPS for RTL8157 and RTL8159 QFN68

This commit enables UPS for RTL8157 and RTL8159 QFN68 by adding
r8157_ups_en(), toggling it in rtl8157_runtime_enable(), calling it from
r8157_init(), and extending r8156_ups_flags() with per-speed EEE flags
and 5G/10G speed encodings.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 510f1947450a2..e36d22b70afbe 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -4496,6 +4534,58 @@ static void r8156_ups_en(struct r8152 *tp, bool en=
able)

[ ... ]

> +		if (ocp_data & PCUT_STATUS) {
> +			ret =3D read_poll_timeout(ocp_read_word, ocp_data,
> +						test_bit(RTL8152_INACCESSIBLE,
> +							 &tp->flags) ||
> +						(ocp_data & BACKUP_RESTRORE),
> +						200, 20000, false, tp,
> +						MCU_TYPE_USB, USB_GPHY_CTRL);

[Severity: Medium]
Does RTL8157 (RTL_VER_16) always assert BACKUP_RESTRORE in USB_GPHY_CTRL
after a UPS power cut, including when optional PHY speed-up firmware is
not loaded?

r8157_init() restricts both r8159_wait_backup_restore() and the u2phy and
u3phy backup-restore patch setup (0xb99c and 0xb9a2) to RTL_VER_17_QFN68
and RTL_VER_17_QFN100, and the only software write to BACKUP_RESTRORE in
the driver is in rtl_ram_code_speed_up().  If RTL8157 does not set
BACKUP_RESTRORE after a power cut, runtime resume times out after 20 ms,
latches RTL8152_INACCESSIBLE, and skips hw_phy_cfg() and
rtl8152_set_speed(), leaving the interface unusable until replug or reset.

[Severity: Low]
Can this share a helper with r8159_wait_backup_restore()?  Both check
USB_MISC_0 for PCUT_STATUS and poll USB_GPHY_CTRL for BACKUP_RESTRORE
with a 200 us interval and 20000 us timeout, and keeping them separate
has already caused them to diverge on RTL8152_INACCESSIBLE checks.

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
As reported by Jakub Kicinski on v7 [1], what recovers the device if this
poll times out during runtime resume?

r8157_ups_en() and rtl8157_runtime_enable() both return void, so
rtl8152_runtime_resume() carries on, calls rtl8152_get_speed() (which
reads uninitialized stack data in ocp_read_word() when generic_ocp_read()
returns -ENODEV), enables NAPI, submits intr_urb, and returns 0.

rtl8152_resume() skips usb_reset_device() when runtime_resume is true,
and r8152_control_msg() short-circuits on RTL8152_INACCESSIBLE before
reaching usb_queue_reset_device(), leaving the interface unusable until a
replug or unrelated reset.  r8157_init() is not equivalent here: on
reset-resume, rtl8152_reset_resume() clears SELECTIVE_SUSPEND before
calling rtl8152_resume(), so the usb_reset_device() fallback does run.

[ ... ]

> @@ -4654,9 +4744,28 @@ static void rtl8157_runtime_enable(struct r8152 *t=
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
> +
>  		r8157_u2p3en(tp, true);

[Severity: Medium]
Should r8157_ups_en(tp, false) run before r8153_queue_wake(tp, false) and
rtl_runtime_suspend_enable(tp, false)?

On runtime suspend UPS is enabled last, and the other UPS runtime-resume
and init paths (such as rtl8153b_runtime_enable() and r8157_init())
disable UPS first.  Updating PLA wake and WOL registers while UPS is
still armed risks having those writes overwritten by hardware
backup-restore after a power cut, and clears link-change flags before
r8157_ups_en() resets the PHY.

[ ... ]

> @@ -9143,7 +9252,7 @@ static void r8157_init(struct r8152 *tp)
>  	ocp_write_word(tp, MCU_TYPE_USB, USB_U1U2_TIMER, 500);
> =20
>  	r8157_power_cut_en(tp, false);
> -	r8156_ups_en(tp, false);
> +	r8157_ups_en(tp, false);
>  	r8153_queue_wake(tp, false);
>  	rtl_runtime_suspend_enable(tp, false);

[Severity: Medium]
Does r8157_power_cut_en(tp, false) clear PCUT_STATUS before
r8157_ups_en(tp, false) can check it?

r8157_power_cut_en(tp, false) unconditionally clears PCUT_STATUS in
USB_MISC_0, making the PCUT_STATUS recovery block in r8157_ups_en(tp,
false) unreachable from r8157_init().  When waking from a UPS power cut
via rtl8152_reset_resume() -> r8157_init() and hw_phy_work,
USB_FW_USB_VER is never cleared, so rtl8152_fw_mac_apply() sees the
surviving version register and skips reloading the lost USB firmware
patch.

Also, r8157_init() only calls r8159_wait_backup_restore() for
RTL_VER_17_QFN68 and RTL_VER_17_QFN100, skipping the backup-restore wait
for RTL_VER_16 before accessing PHY registers.

[1] https://lore.kernel.org/r/20261021005214.1255071-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072343.2411=
-1-nic_swsd@realtek.com?part=3D12

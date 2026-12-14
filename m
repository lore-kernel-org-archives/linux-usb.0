Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255477;
	b=dMzshr1YnKdx5sKMq+B5HtvS9ZscvWXm8JHFKnIJ4p2UXBhIngoLPNVyHeHd7n4RBotP
	 TIS3gmXhmztsa5Jlmd95FsrEJKA71OHxuHi+O0HtoAtN8mepHTeYioxGwlrSgKn+9ytCH
	 UnkJjf6jElyGUPm5FO7G5nzMwPerAr2ygPwe+slOuBHPaokuXMJti8kI4SXM8jJM6DY8I
	 i/LcQfA65xXDdW6YbpPwiSbet5lQmzGouJrFjKx77e8Y1QfmdHtIKbvzMQit5C4hzfJXE
	 CGZkqGBqOUhLPj0Dl6vMbgvr4tpSW9OVa6Ct/2N18/93o4HgXLbruj1Gb06Ph/isLog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1W2inyDmi7Q4tx2F4/4/dqrzXZmOLzU63ui1tSu0U6Q=;
	b=KaycKkGzsyhukTlgtEqAqPd2fbqy2HxXzNdQAM03oC/A/cfUNv459qS92dmVU/Co69BK
	 4ApXm1XidfiBIVMydpOXl0G4donNWABZgmhjL68k46bvW60sme37/2jJSci6kKEtHX2Tm
	 5jk3TFkFeKGit1wj8J6wqbm8FIFFlOib5CXSpNdZFxz1A1EDZpqRcxedeI8mioFqp81Zj
	 nv2KR6DJLeikNWmIRm/PKZcaMjbQXPLkIMygtTbgOELwVE2Sih56nEYJPbfYJL9OlXgXI
	 w3XYaCeVxW7k6g+42pHxxVTRa/O6QNPJqplXyvN6SBmLnlV8LuMWeUQp6Ozx4gkWDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNo9N39l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A712606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNo9N39l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C0A1F00936;
	Mon, 14 Dec 2026 13:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255477;
	bh=1W2inyDmi7Q4tx2F4/4/dqrzXZmOLzU63ui1tSu0U6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNo9N39lPU5uDCYNAjcP6TTGDb+dB9P4Dj5vapgvIH9RqKYb8v0UsgtdBIj7DUd8p
	 kMb8m57OBf4n8kNsfESsh4jnomOtKMaWwlkdRqUP/uM3u5nW+JvcJ66cMX95ZBSwpX
	 fkkJnhHRhsn71NGe7qydDdzgsdCT2hXy/GExpgoMGLhJx7zDXalZXCj8V5tIKMSps2
	 4MTPZeOaLLHzCufg4DnHGi+BTVpYiAxMaKW+WrZKuP4mewaCqLNi1TpjUiYv4dSm68
	 z33eX46xnemM9SJ+a2zBjB+SOLW8F3tHJi0NpOQ8A1VP50vQQ9F6SJuegD2sLsGyAO
	 COwQXoVZKqgsg==
Message-ID: <sashiko-outbox-268618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: Do not enable TMU on routers that do not
 support time sync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rahimi" <rahimi.mhmmd@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
References: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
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
Date: Mon, 14 Dec 2026 13:37:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] thunderbolt: missing parent and root tmu.supported checks
  when enabling TMU
- [Medium] thunderbolt: stale parent port TMU state not disabled for
  TSNS=3D1 routers
- [Medium] thunderbolt: tb_switch_tmu_is_supported() swallows
  tb_sw_read() errors
- [Medium] thunderbolt: missing cap and USB4 checks in
  tb_switch_tmu_is_supported()
--

commit 0e749baa0bf6798186ee629c3910b2a64c8f4e9d
Author: Mohammad Rahimi <rahimi.mhmmd@gmail.com>

thunderbolt: Do not enable TMU on routers that do not support time sync

This commit reads the TSNS bit in TMU_RTR_CS_0 during TMU initialization
and records whether a router supports the Time Synchronization Protocol
in sw->tmu.supported.  When unsupported, TMU stays off and
tb_enable_tmu(), tb_switch_tmu_enable(), and tb_switch_tmu_configure()
skip enabling it.

> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 9377f04e6efa9..5bf05f79eef03 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -329,6 +329,10 @@ static int tb_enable_tmu(struct tb_switch *sw)
>  {
>  	int ret;
> =20
> +	/* Keep TMU off if the router does not support time sync */
> +	if (!sw->tmu.supported)
> +		return 0;
> +

[Severity: Medium]
Can returning early here leave TMU enabled on the parent router's
downstream facing port?

When a previously connected TMU-enabled router is unplugged,
tb_handle_hotplug() calls tb_sw_set_unplugged() before
tb_switch_tmu_disable().  Inside tb_switch_tmu_disable(),
tb_switch_tmu_rate_write() then returns -ENODEV before disabling time
sync on the parent downstream facing port.  If a TSNS=3D1 router is then
plugged into that port, neither tmu_mode_init() nor tb_enable_tmu()
clears that stale port state, so the parent keeps sending Time Sync
packets to it.

When !sw->tmu.supported on a non-root router, the parent downstream
facing port should have TMU disabled (DTS set, UDM cleared, and on USB4
v2 ports ADP_TS_INTERVAL and EUDM cleared).

[ ... ]

> diff --git a/drivers/thunderbolt/tmu.c b/drivers/thunderbolt/tmu.c
> index cf779874c6756..33d462b2d9056 100644
> --- a/drivers/thunderbolt/tmu.c
> +++ b/drivers/thunderbolt/tmu.c
> @@ -119,6 +119,19 @@ static int tb_switch_set_tmu_mode_params(struct tb_s=
witch *sw,
>  	return ret;
>  }
> =20
> +static bool tb_switch_tmu_is_supported(struct tb_switch *sw)
> +{
> +	int ret;
> +	u32 val;
> +
> +	ret =3D tb_sw_read(sw, &val, TB_CFG_SWITCH,
> +			 sw->tmu.cap + TMU_RTR_CS_0, 1);
> +	if (ret)
> +		return false;
> +
> +	return !(val & TMU_RTR_CS_0_TSNS);
> +}

[Severity: Medium]
Can tb_switch_tmu_is_supported() read ROUTER_CS_0 when a router has no
TMU capability, or misinterpret bit 29 on pre-USB4 routers?

tb_switch_tmu_init() leaves sw->tmu.cap at 0 when TB_SWITCH_CAP_TMU is
absent and still calls tmu_mode_init(), so this reads offset 0
(vendor_id/device_id) and tests bit 13 of device_id as
TMU_RTR_CS_0_TSNS.  For pre-USB4 routers (!tb_switch_is_usb4(sw)),
TMU_RTR_CS_0_TSNS is a USB4 bit definition and can falsely mark a legacy
router as unsupported.

Checking !sw->tmu.cap first and only testing TMU_RTR_CS_0_TSNS when
tb_switch_is_usb4(sw) is true would avoid both.

[ ... ]

> @@ -359,6 +372,23 @@ static int tmu_mode_init(struct tb_switch *sw)
>  	bool enhanced, ucap;
>  	int ret, rate;
> =20
> +	/* Off by default */
> +	sw->tmu.mode =3D TB_SWITCH_TMU_MODE_OFF;
> +
> +	sw->tmu.supported =3D tb_switch_tmu_is_supported(sw);
> +	if (!sw->tmu.supported) {
> +		/*
> +		 * The USB4 spec does not allow enabling TMU on the
> +		 * downstream facing port connected to the upstream
> +		 * facing port of a router that does not support the
> +		 * Time Synchronization Protocol so keep it off.
> +		 */
> +		sw->tmu.has_ucap =3D false;
> +		sw->tmu.mode_request =3D TB_SWITCH_TMU_MODE_OFF;
> +		tb_sw_dbg(sw, "TMU: time synchronization not supported\n");
> +		return 0;
> +	}

[Severity: Medium]
Does this regression swallow tb_sw_read() errors during TMU init?

Because tb_switch_tmu_is_supported() converts any read failure into
false, tmu_mode_init() now returns 0 here before
tb_switch_tmu_rate_read() can propagate the error.  tb_switch_add() and
tb_switch_resume() rely on tb_switch_tmu_init() returning a negative
errno to abort adding an unresponsive router or to detect a lost router
on resume and mark it unplugged.

Returning an int from tb_switch_tmu_is_supported() and propagating
negative errors would preserve the existing error handling.

[ ... ]

> @@ -951,6 +979,9 @@ int tb_switch_tmu_enable(struct tb_switch *sw)
>  {
>  	int ret;
> =20
> +	if (!sw->tmu.supported)
> +		return 0;
> +
>  	if (tb_switch_tmu_is_enabled(sw))
>  		return 0;
> =20
> @@ -1033,6 +1064,9 @@ int tb_switch_tmu_enable(struct tb_switch *sw)
>   */
>  int tb_switch_tmu_configure(struct tb_switch *sw, enum tb_switch_tmu_mod=
e mode)
>  {
> +	if (mode !=3D TB_SWITCH_TMU_MODE_OFF && !sw->tmu.supported)
> +		return -EOPNOTSUPP;
> +
>  	switch (mode) {
>  	case TB_SWITCH_TMU_MODE_OFF:
>  		break;

[Severity: Medium]
Should tb_enable_tmu(), tb_switch_tmu_configure(), and
tb_switch_tmu_enable() also check the parent router's tmu.supported
(and tb_switch_tmu_post_time() check root_switch->tmu.supported)?

If a host or intermediate router sets TSNS while a child router has
sw->tmu.supported set, tb_switch_tmu_post_time() still reads
grandmaster time from root_switch (it only checks root_switch->tmu.cap),
and tb_switch_tmu_enable() still programs TMU registers on parent_sw
and its downstream facing port.  In uni-directional mode,
tb_switch_tmu_enable_unidirectional() also writes a non-zero rate to
parent_sw while tb_port_tmu_unidirectional_enable(down) silently
no-ops because parent_sw->tmu.has_ucap was forced false, leaving the
link in an asymmetric TMU configuration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132218.3958=
91-1-rahimi.mhmmd@gmail.com?part=3D1

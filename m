Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498346;
	b=nUSizOl27CRbhfzzARGnpW4X4pdGhrr1suXpZIkyBxeyxG0PTmuunCP8HyrP0EwCJQq3
	 mH3Fy++QOPW8UIla1STrQev3jXWXWfErNXKbC0zLG9fpH2Wq1Qfn9MBLe9nehr5s7Lb+c
	 JhkboHyRvJystU3iQFWf3DvDcn9b3Os10Wv7mPbWxPb6sQzAvWRmd7fBdo7mboKJ4mfu7
	 wPMBX4NoZ/qIGFtw4bHSOnNWdXWH1rAq5F2V/pVG4Y31gr5kt02o1JaHUBtZKGfOC8xXa
	 1xcs1znYIU32PzMnK3PhACvpS7VxQawuei4RDPqliAjZhy4GUps4xcL9IvVoLcggMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DsGUHDXP+Bl5KgMN2rNeZ3gE+OpnKcGTAN8eQhypCP0=;
	b=RuMA5LykQLrqmmHLADgHFRIipvnSe8r9pBogDAdEpSJKRoULkv3Vb2KDfzVq1gTdCwpJ
	 q2aUXYxAeb3+4pqucJG8elq96P7gSxjyxRSkWdDQieUQIw7hJsO8Ipp4m5aDh5m8DLR6f
	 EvuB3M4VSO3pQmq9sPQ3fFfb4bZspjGWvhiyrXT0xNxQQFLJMEMva6wfqnwbC/EkF/p2G
	 OGzElKi4JLpQAmRURpCKi/iD5uDOK2Qu0hCHG51D3mtz+hFXPrcYYw682oARKsWtFAwUR
	 BDe1MlQyAZzN/mXoZzudeCtmDBZb8GBxP2wg1T2zBpi7Y/W+/3MHDqfC684QA33KFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCQ9UHQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA4606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCQ9UHQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4341F01564;
	Thu, 17 Dec 2026 09:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498346;
	bh=DsGUHDXP+Bl5KgMN2rNeZ3gE+OpnKcGTAN8eQhypCP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bCQ9UHQZlWD8NN583IWBmI2Fv8zWPeyz+CqhkOpE7x5MAKDAOiJoUOCOykwXQML0+
	 csiLTj/9G50uMkpLP0Y5mbwjJxrqfbdqpbYdfFLvzXOxxPE2bogg2QQ4WijV2kH8bY
	 WvkEY7g98V9WHthyXOkNF6eL+MoS8LgdTLiXXXq4WHlkwa4bGUUyQ3HOXLSH8Cd8xF
	 mF1vjub92jk/4w6DHmiUlH0wlkz+rPy6iYa1xv4+cCMvb2J1BjIzX8ZUuWZZ6QtOvK
	 nkxnLq8mb5c5NVU2wOMyiGQ41nXKurFuv/klx+lCiaQn6O79SWnStLslYOBnEagZ9m
	 Ve27iq0TBpfVw==
Message-ID: <sashiko-outbox-274854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SHUsIFl1cmFuIChDVyk=?= <yuran.hu@hp.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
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
Date: Thu, 17 Dec 2026 09:05:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] thunderbolt: !runtime gate in tb_switch_resume() skips
  direct_complete resume
- [Medium] thunderbolt: tb_port_wait_for_link() misses ports already in
  transient unplug
- [Medium] thunderbolt: 6s serial polling in tb_port_wait_for_link()
  stalls resume_noirq
--

commit caa339ec6e2902f4c99281f3ca5dbe1b93fc2df2
Author: Hu, Yuran (CW) <yuran.hu@hp.com>

thunderbolt: Allow link retraining on system resume

This commit splits tb_port_wait_for_link() out of tb_wait_for_port() and
extends the polling limit from 10 to 60 iterations (6 seconds) on system
resume once a downstream port reports TB_PORT_CONNECTING.

> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index d22d8db8f8906..be2809a03e959 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c

[ ... ]

> @@ -542,9 +527,13 @@ int tb_wait_for_port(struct tb_port *port, bool wait=
_if_unplugged)
>  				return state;
> =20
>  			/*
> -			 * After plug-in the state is TB_PORT_CONNECTING. Give it some
> -			 * time.
> +			 * A link can appear unplugged between training attempts
> +			 * on resume. Allow six seconds in total once training
> +			 * starts, without restarting the timeout on each poll.
>  			 */
> +			if (system_resume && state =3D=3D TB_PORT_CONNECTING)
> +				max_polls =3D 60;
> +
>  			tb_port_dbg(port,
>  				    "is connected, link is not up (state: %d), retrying...\n",
>  				    state);

[Severity: Medium]
Can this miss a port that has already dropped into its transient
TB_PORT_UNPLUGGED interval before polling starts?

For active USB4 ports, tb_port_resume() calls usb4_port_device_resume(),
which is a no-op for online ports, so downstream links start training
concurrently when the router wakes up.  tb_switch_resume() polls ports
serially and recurses into each earlier port's subtree before moving on.

If an earlier port delays polling long enough for a later port to enter
the ~2.4-second TB_PORT_UNPLUGGED gap, all 10 initial polls see
TB_PORT_UNPLUGGED and max_polls is never raised to 60, so the dock is
still disconnected.

[Severity: Medium]
Does latching max_polls to 60 on a single TB_PORT_CONNECTING sample risk
long serial stalls in nhi_resume_noirq()?

Once max_polls is raised to 60, there is no cap on subsequent
TB_PORT_UNPLUGGED polls and no shared deadline across sibling ports.
A failing port that briefly reports TB_PORT_CONNECTING stalls for 6
seconds, and tb_switch_resume() accumulates those waits serially.

Because dpm_noirq_resume_devices() waits on async_synchronize_full()
before resume_device_irqs() and later resume phases, multi-port stalls
block whole-system resume and can trip the single DPM watchdog timer
covering nhi_resume_noirq().

[ ... ]

> @@ -3609,7 +3614,7 @@ int tb_switch_resume(struct tb_switch *sw, bool run=
time)
>  		if (!tb_port_resume(port))
>  			continue;
> =20
> -		if (tb_wait_for_port(port, true) <=3D 0) {
> +		if (tb_port_wait_for_link(port, true, !runtime) <=3D 0) {
>  			tb_port_warn(port,
>  				     "lost during suspend, disconnecting\n");
>  			if (tb_port_has_remote(port))

[Severity: Medium]
Will passing !runtime here skip the 60-poll budget on direct_complete
system resume as well as runtime resume from USB4 sleep?

USB4 routers and the NHI enable runtime autosuspend, and nhi_pm_ops has
no .prepare callback.  When the NHI is already runtime-suspended before
s2idle, pci_pm_prepare() enables direct_complete and skips
nhi_resume_noirq().

System resume then runs nhi_complete() -> pm_runtime_resume() ->
tb_runtime_resume() -> tb_switch_resume(tb->root_switch, true).  Since
!runtime is false there (and on runtime resume from
usb4_switch_set_sleep()), max_polls stays at 10 and the dock disconnects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/MW4PR84MB13699F59DA=
73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM?part=3D1

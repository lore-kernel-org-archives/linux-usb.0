Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820715;
	b=yK72ElTEOnb2soBvHsMtQvadn+ugGGgulFZSDT0gM1X4rAeU56cQw1lCsYouhPSzRsgs
	 fId8TmOMeOkIJf5mFlIjnnWDDCsgEduUmUJMWWzxVIVYGrDJG33kFzP3rLChaR/zWRpKf
	 yae3fJovxfQa8DnjrwGqVL2y8SuzGq2o3aMhrJYDoKO1ZrchiyPJeegIGd9oZaNsEaIQg
	 crqhjxZzdV0uQcxYZNCo3SDJvaBUz7wYy1qk0+V6ftFZgUN53iwwUfrdYCmfMMJEt9T74
	 83IoQtpKek+LLl2boWJuPXIVPqkdLfulw5vRJY2RiOjTeiFrwYkLijHqry5tvEZbtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iAjEQN9KHbl/tTf1+ageWxwwSHamMRfpylbDHSY65+U=;
	b=1LV/r7p0Eq4PmGKBDAadDkPPVVNHRe8sCQC8WT4T/Bq/wSOdl1QyH7MDpRDKdQ00gtAu
	 ARwhelI1oLNPoFX+iAAxDtxN5i78s80gSXOkp4+JDnCF1oZnnpo7f0/kUUp0PMNK2/D7e
	 musgTKKvzn3YlEpXSMpOznuVzypje5vdYv+axHrqnRgMQ7mVvba7B/91DVz1w9LDTMllz
	 gwrUs786CXdNDrYh6jBITV0Igy2lDH/5AnXbCv4a+E/u1Mm0LXKuS/bgQCbOlxKxa0wmi
	 TA0Q+9MDN5e6JMN/OA5LA9BEHQWw3qA724RKGaARh4U/EbCluUI4jeGstHax4V1qvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlm4LIo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31AA606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 16:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlm4LIo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A3E1F000C4;
	Fri,  1 Jan 2027 16:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820715;
	bh=iAjEQN9KHbl/tTf1+ageWxwwSHamMRfpylbDHSY65+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vlm4LIo35E6wFmB7DHLBFnFRTy1tkRFpM/qAi9zEzLYv4Znk+oRb9IDEYTe5f/a1Q
	 Ss0eF0UWAAQkgdTJu/Pf5K4SOZ30DR+10AARBf4plgUD0DTP2kPVS/pTF+9NPgkKqI
	 K+9xK8QofLuJQ2oiMN36SveYAbX0yg5T6y/VWIuCP5zTb/4vr6amCT3YwEcisUNwuU
	 5AFQxMviAPvdxCCLgks62sSAF3LuJqDl4W5p0RUsLxQi71GJgykij50vp5ENc5J//j
	 NZotDE/IjZD4qUfcxIb+Wkf5O/Wc9QNFiEdoSkl/HpTS9bp34P7QuSpzbiQzkzyO9H
	 XhZak74rIRcug==
Message-ID: <sashiko-outbox-294849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: composite: skip functions without speed
 descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101160625.44487-1-bugs@stellman-greene.com>
References: <20270101160625.44487-1-bugs@stellman-greene.com>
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
Date: Fri, 01 Jan 2027 16:25:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: gadget: set_config() activates configs unsupported at
  current speed
- [Medium] usb: gadget: composite_setup() dispatches to functions
  skipped in set_config()
- [Medium] usb: gadget: composite: set_config() skips functions without
  gating callbacks
--

commit 71c195b4f1347f72a1f0e24cda2f0c3df55a50cd
Author: Andrew Stellman <astellman@stellman-greene.com>

usb: gadget: composite: skip functions without speed descriptors

This commit skips functions that lack descriptors for the current speed in
set_config() and stalls USB_REQ_SET_INTERFACE for them in
composite_setup().

> diff --git a/drivers/usb/gadget/composite.c b/drivers/usb/gadget/composit=
e.c
> index aab72dc06436a..adfdaec7ff8da 100644
> --- a/drivers/usb/gadget/composite.c
> +++ b/drivers/usb/gadget/composite.c
> @@ -1001,6 +1001,8 @@ static int set_config(struct usb_composite_dev *cde=
v,
>  		 * configuration's setup callback.
>  		 */
>  		descriptors =3D function_descriptors(f, gadget->speed);
> +		if (!descriptors)
> +			continue;

[Severity: Medium]
Does skipping every function without speed descriptors let set_config()
activate a configuration that is unsupported at the current speed?

Unlike count_configs() and config_desc(), set_config() matches
iter->bConfigurationValue without checking the configuration's speed flags.
For an HS-only FunctionFS config at full speed, it now enters
USB_STATE_CONFIGURED with cdev->config set instead of returning -EINVAL.

Checking that the matched configuration supports gadget->speed before
activating it would avoid configuring an unadvertised configuration.

[Severity: Medium]
Can composite_suspend(), composite_resume(), and reset_config() still
invoke callbacks on functions that set_config() skipped?

In a mixed-speed configuration (such as an FS-capable function alongside an
HS-only FunctionFS function at full speed), cdev->config becomes active
while the HS-only function stays on cdev->config->functions without ever
having f->set_alt() called.

Subsequent bus suspend, resume, or disconnect still calls f->suspend(),
f->resume(), and f->disable() on it.  For FunctionFS, this delivers
spurious FUNCTIONFS_SUSPEND, FUNCTIONFS_RESUME, and FUNCTIONFS_DISABLE
events without FUNCTIONFS_ENABLE, purging any unread FUNCTIONFS_BIND event.

Tracking per-function enabled state avoids this; re-checking
function_descriptors() in reset_config() is not reliable because UDC
drivers such as m66592_usb_disconnect() set gadget.speed to
USB_SPEED_UNKNOWN before calling disconnect.

[ ... ]

> @@ -1920,6 +1922,8 @@ composite_setup(struct usb_gadget *gadget, const st=
ruct usb_ctrlrequest *ctrl)
>  		f =3D cdev->config->interface[intf];
>  		if (!f)
>  			break;
> +		if (!function_descriptors(f, gadget->speed))
> +			break;

[Severity: Medium]
Should the other per-function dispatch paths in composite_setup() also
reject functions that were skipped in set_config()?

Skipped functions remain in cdev->config->interface[] and
cdev->config->functions, so USB_REQ_GET_INTERFACE still calls f->get_alt()
and succeeds for an interface whose USB_REQ_SET_INTERFACE now stalls.

USB_REQ_GET_STATUS and USB_INTRF_FUNC_SUSPEND only check
gadget_is_superspeed(gadget) (max_speed rather than gadget->speed), so on a
SuperSpeed-capable UDC running at lower speed they invoke f->get_status()
or suspend/resume callbacks and mutate func_wakeup_armed / func_suspended.

Class and vendor requests under unknown: also still reach f->setup() via
f->req_match(), USB_RECIP_INTERFACE, or the single-function fallback.  In
FunctionFS, ffs->state is already FFS_ACTIVE after bind, so
ffs_func_setup() queues FUNCTIONFS_SETUP without ffs_func_set_alt() running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101160625.4448=
7-1-bugs@stellman-greene.com?part=3D1

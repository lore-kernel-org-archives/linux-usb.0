Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293456;
	b=Tw16dhLNOn8HkFtSexCPLNhoFOlCBCu2EBio+LWXmBBK/n2p7ehC4G7Mv5LrRyhmV2dx
	 A4ArMYqiwRUIvGwl70hYW3AGjdOPKhQRdapLfLVHdyXRVfEChx88CmT/eFYTWvdVcixGT
	 18xBTSL+CFLaQNCOLAHeyoEv0tfJyMD/Jgr+uY3dsHpOo4puxrfbtTNHxjPjTGWSfzxRB
	 cNeAHi8o9j1EnqWDHf6ZEmr6qnFJltWZdFEl7qpbamMTsBmiqZl9JTyGJ2CErTH/m0fSa
	 hOJZ4XpMBZDpGeHn/P4accqtrkDIDTKLAgLm10TIPn9z01Rhoy0TYLVkbywnKFMeqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QObdfhQbmz+7jMj8zIPcmaC+b54qPm2gP4vPILAIGqA=;
	b=cYurbBK0P5nOd7xFlo8U3qMRSKwqTFD1zgI75ch1x24IiE1/jy4t9A2SFoNrpGFj2WyD
	 LckyQwK3UEDVVPv76gxsiTTOVCzwASGmmf6wwBL3Z1BlqHi73ALeFbiPl6+eS2oYODBQy
	 UrJeEHUL5jSSAP00TUcSDu56TKNeMvHTXbFe7SQG9VZ1U+m6C2IFTDme7Mnop5ofVyVEH
	 l7Nor6tqpsM4gvZnAHzNsemhqvYqMADNosfiENfvQ1CGMAtUnhplydmJVMlrT/K/EUoOG
	 oCf4HlCCudkamk9E6Y90QurKWuKwu8jU0Fyh6NlwF0zRupIExKHrNpl4Ee5Go4U60FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GC683DGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DFA606A31A;
	Sat, 26 Dec 2026 13:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GC683DGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9F71F000D9;
	Sat, 26 Dec 2026 13:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293455;
	bh=QObdfhQbmz+7jMj8zIPcmaC+b54qPm2gP4vPILAIGqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GC683DGB9EZTPogYCTvNvDulrmlIQI1G3Rd7kwZzWLTfMlq8af+xNmVUt/SMC8AX8
	 8sQNL6RK4XTFgXOtrKPMEHn/BxCYlunAEO7FRyIZ0dvFwix/ndDQRolh0QlhbuYzaJ
	 iNEZEeXuH6lDCEg8st5SSL6Z/1HCBXM1AdZ31J41MR3RAH/fFm1IFZ8+D54RkE7q/s
	 PAIdw8Jnux07iaNipZOLtUPeyD8YJ0fC3DpQYGNT7F8dsEoxilbCdfJ1XAhzE42bNL
	 gnvRpUm5mqv/rdkx/4+m3tOZQEEkaO5//H8rC2//kZXTThlhK5/L+1u6qeoF4P74Sx
	 F3zPCE5XK7s5w==
Message-ID: <sashiko-outbox-288996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/35] usb: typec: Balance the module reference of an
 active alternate mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-3-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-3-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:57:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: unlocked races in typec_altmode_update_active()
- [Low] usb: typec: typec_probe() fails to pin module for already-active
  altmode
- [Low] usb: typec: Fixes tag cites 8a37d87d72f0 instead of b0fcdffdd626
--

commit b7d28c92687726bd5916d506500436fb089c8bf0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> usb: typec: Balance the module reference of an active alternate mode
>
> typec_altmode_update_active() takes a reference to the alternate mode
> driver module when the mode becomes active and drops it when the mode
> becomes inactive, in both cases only if a driver is bound at that point.
> If the port driver marks the mode active before the alternate mode driver
> is bound to it, no reference is taken, but one is still dropped later.
> The reference count gets too low, and the following activations and
> deactivations trigger the warnings in typec_altmode_update_active() and
> module_put().
>
> Remember the module the reference was taken to and drop only that one.
>
> Fixes: 8a37d87d72f0 ("usb: typec: Bus type for alternate modes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
Should the Fixes tag point to b0fcdffdd626 ("usb: typec: Prepare alt mode
enter/exit reporting for UCSI alt mode support") instead?

Commit 8a37d87d72f0 ("usb: typec: Bus type for alternate modes")
unconditionally dereferenced adev->dev.driver->owner, rather than skipping
try_module_get() when no driver was bound.

[ ... ]

> diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
> index cbd90d36ea951..f95418d020b58 100644
> --- a/drivers/usb/typec/class.c
> +++ b/drivers/usb/typec/class.c
> @@ -299,16 +299,19 @@ static void typec_altmode_put_partner(struct altmod=
e *altmode)
>   */
>  void typec_altmode_update_active(struct typec_altmode *adev, bool active)
>  {
> +	struct altmode *altmode =3D to_altmode(adev);
>  	char dir[6];
> =20
>  	if (adev->active =3D=3D active)
>  		return;
> =20
> -	if (!is_typec_port(adev->dev.parent) && adev->dev.driver) {
> -		if (!active)
> -			module_put(adev->dev.driver->owner);
> -		else
> -			WARN_ON(!try_module_get(adev->dev.driver->owner));
> +	/* The driver can get bound to a mode that is already active */
> +	if (!active) {
> +		module_put(altmode->active_owner);
> +		altmode->active_owner =3D NULL;
> +	} else if (!is_typec_port(adev->dev.parent) && adev->dev.driver) {
> +		if (!WARN_ON(!try_module_get(adev->dev.driver->owner)))
> +			altmode->active_owner =3D adev->dev.driver->owner;
>  	}
> =20
>  	adev->active =3D active;

[Severity: Medium]
Can concurrent driver unbind or probe deferral race with
typec_altmode_update_active() and cause a NULL pointer dereference or
double module_put()?

Port drivers such as ucsi_altmode_update_active() call this without
device_lock(&adev->dev), while driver core mutates adev->dev.driver under
that lock.  Because adev->dev.driver is reloaded after try_module_get(),
concurrent probe failure can clear it in between:

CPU0 (ucsi_altmode_update_active)      CPU1 (really_probe)
typec_altmode_update_active(adev, true)
  if (... && adev->dev.driver)
  try_module_get(adev->dev.driver->owner)
                                       dp_altmode_probe() -> -EPROBE_DEFER
                                       device_unbind_cleanup()
                                         device_set_driver(dev, NULL)
  altmode->active_owner =3D
    adev->dev.driver->owner            <-- NULL pointer dereference

If driver_unregister() runs between the check and try_module_get(), this
can also be a use-after-free on adev->dev.driver.

Without synchronization on adev->active and altmode->active_owner, a port
driver and typec_remove() deactivating the mode concurrently can both pass
the adev->active check and call module_put() twice on the same
active_owner.

Because typec_remove() and cix_pd_altmode_set_active() already hold
device_lock(&adev->dev), synchronizing this requires a dedicated lock on
struct altmode rather than taking device_lock() here.

[Severity: Low]
Should typec_probe() also pin the driver module in altmode->active_owner
when binding to an already-active alternate mode?

When a port driver marks a mode active before the alternate mode driver is
autoloaded, altmode->active_owner stays NULL even though drivers like
dp_altmode_probe() take over the live session on probe.  As a result,
rmmod succeeds instead of returning -EBUSY and tears down the active mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D3

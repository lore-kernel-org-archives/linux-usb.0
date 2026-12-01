Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113736;
	b=Ushz5RmKetF5bTI9atOJEtZwANYdsTnlBrRPRlhq/NwWoL5pAb7AaC0t6d/8/6UNNSRc
	 D3V1lDkA7htLFa8YNWetfjoOYbwecUqPyOwr+ycLQcZIEg6cFbDnHX9lKawKvUCCXO8jT
	 Rl0mmmkzDQ+GhEmHRIRuh+4GAUJmCUMjgJvOFuaUgJXje0Rqdbx13pmbyxupjdG2elBpw
	 Go5kDq8nNcBW47oTgMvRCijE9MLt9EEbJ4ZnJv7knXEY5qTr3ZrNs095T0JUWcXb9Gfhp
	 gtpUnaxCsYBLPxdu5fLMCpz3s+vLF1lhBabJcM25CuSbmAFhx6FUCMqVXo352XXMpnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
	b=36Ph3UF03s8MlYNc0ib8vP+RGhqxoroiSFBhVcB5suKJ1VpSrcszQ2sQEwvNzI/CTg91
	 SokvTv+X6WROKr8ED8sQebX9lJxHOMZjgamgEIxaBj2ibiBSQqk6lfi+bUPGPU5lBXIig
	 fYwXoRRRMIC7DwL+mK1reO0h4ibTkPaS4j8RxP79I4L6lEvQqeX2zBBmqtMS38YwLzeT6
	 TtelIC8qouBbKKFMY8VAxls7tdRKoWFX9EK8imWHnwhPNzDyPx3K2ksHnWzClSoH4gryq
	 cNTeUWX+u6YWgu4bm2FfP6aKTSfuX+StdItIabCS/t9pK264b4opVRjryaSaBeWl70w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Li2v526g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91591606A327
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91591606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Li2v526g
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so1222911f8f.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113734; cv=none;
        d=google.com; s=arc-20260327;
        b=qvDO4YQdeGa4+dSHk6MR56KRCHnF/vuHklbxLDwFvPmoxMRd4b6Izks9+B0699+Z5u
         WdhbZ/Quo7PtybDRIYAxqup4UdsskUpeCdr0xmkNb2J25pxZ6WqxHJGkkshN/FW5BMQY
         DGGUPMZZsG/XIH4Jb8JfQd6sJ50U4Fep5oL3Ef9yzi2VmMWx74lfRtFG2Pll6pHh+NTD
         8OCxpmcA2bk6j6pk709adIy0HJIAnL+DzFYwKFTKGPH7RT/psiJgE8nXgg45LWgKwCtg
         BsWsAOPH8dv3GSxP29bLEkC47IyExhuvLgQKyBXNZabqYP/s/53n1+tWhhAW7bNYZb9w
         Lrrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=cAuPrPxx3xysOgHJDTkIQaRs2D9WvICYIBMXwm4FY/MxxXtphsUaukDKhoizdx/tsm
         fbxYwxmTlB+7+/KfOkkI9boekjBC43WDV60lDyzvd0xiwdZ9j0HWeo4oyMf9JzxFl+sO
         MW5wPU+0ooadu4ZwtyVecNRXVbFqr4fenjdMdwcLhnWhqnnzBe1SAQZcjcXDZNOIL5BX
         RuwX2/4FA5BTOx+neGCf+x720l0IFoZur95upARkiPnNsV5pABPJJESchAclwmDjLTP6
         dYObpV0BimgfuYe8frJtamNjNVl6vvB4aq2t10f/Yli3B511DdJ6DjtwW8Ti9NxgMOkW
         WXFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113734; x=1796718534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        b=Li2v526gtNIVzCTpU97OwV8kmk3mFylkyandQUGPsO21oLpNqvi/1M92BWUItzUdXa
         Q3xiYWKoDbfXnF+EU+YYkQK+46Nb9D3ouNtkymLlPD+RaVmPj+yP2VFQ++3lF7bEq0bM
         us7S2c43I926MMYUNHGwPkeIuscMpyvnJbkeNAbVHtmigcvYvk8MHgJvnRG+5VqaEK3M
         USafvP4Ka5mnNfzmDYmwAL554uIbqgOTlyqLCCeKM4oGhXMUi7eDqOtZc5tnvytZAhjj
         pseDOWem3Xn1B+277/DxPPsywY3HzCQkU/koSUCxtfbIsEJrppPnoazw3iSiI70EB532
         WeJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113734; x=1796718534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIQTP7ltUpF5R+bRk+szqzr9DbVbDKWLQqSnNiEDMtU=;
        b=ZwAp/J303fZ5fRgjSMvpBRdgONAmFlD2SHEm0k3VdpcRwgNd63XBi46JXxkIKiAC+2
         FA64hql7PBSyH0PUwLohMN/6XuxUDmOq/BDrpGRrAZeNclSZmWfCCc2Jv6Wsoq8FHitA
         aLdQAPCKbZuHB+0fh1sZ9zGtiqOyWzi1dYQ9DS5i3wksGNfe7p/QyLTs9lf8IY1Ia8lw
         p/aXMLTUKwmqmIGQhFRdvX5BytNboTNL/K6x0Z7sd+GySy9o/mN6HjALXcqp1ddGcDQN
         l501fom0/rFYDSFG7Cc6Chuovd5XmwGSW0e1NsmAuFRJiSBkLijA3Xbp8TYOQb2GzkUi
         Gyqw==
X-Gm-Message-State: APuU4Z8svA1bIbJW21Jlg6STg4ivz/doqyZ3W+gk0y0SzOSHB2IwEMn5
	q3PIqZTe7ww2P2psIT2p9o6u7OQdzlyatRLzlKo2Rt37QzHpGwYimkq9B5VW6iKgL+qaVoisWQq
	hSkwH1AerEjcOGs4nP5+3oOzLuds7Tq8IYR1ebmNOHg==
X-Gm-Gg: AZFdTZc2ktDWce+fUk2qGVe9LOA35o3D+hP3gpu0NSihW/TXaK36u7fYMymKtbapq3Y
	kUBvG3ZBrHyGz7UiX4WAH50erO3C2xCIhqhZz7b7N30gjGIhrwHZLF/uyHNxa4o5wLV2/Pm6d1p
	GXxas8ANk580rd4Wt5ho6YRQYp4PY8PHNOJFgu3War3WXs5mILVbUInkUy4F9YDdGw9fDV5h/RJ
	1hnA5sLfZaqsHtbZZ9sQ2dNYo5aK6x8oz2D/sFnSgYN/cAG+L74jmiscYn9x/aG+oyU3ez6WVU6
	cY9A03Cu5RKwsFPbuWmpGn6Vqj0Aj7Hlmp2mmh0J25GzOXXuiEuIn3Z/M/zg+eEYq1Q6HCSITPw
	DcoCwSRbBPSejnJQopyJSqrOPSpsOm803vY9x
X-Received: by 2002:a5d:5d0a:0:b0:4a5:d259:4c57 with SMTP id
 ffacd0b85a97d-4abab7df50dmr82563107f8f.2.1796113733571; Tue, 01 Dec 2026
 00:28:53 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201072944.73205-1-ziyuzhang201@gmail.com> <sashiko-outbox-242778@kernel.org>
In-Reply-To: <sashiko-outbox-242778@kernel.org>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 1 Dec 2026 16:28:41 +0800
X-Gm-Features: Aa3M54oUlnYit8gQ_ze4toSS1z3VVLJSjDwuV2HcSySWztWPu7m8FarOyyvY7kk
Message-ID: <CACPoYJxjE8M9KB1beC6RvTAXpbGBNyz96sL1AtNtBe-Znz3uzA@mail.gmail.com>
Subject: Re: [PATCH] PM: core: Do not wait for a device's own completion
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 15:37, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PM: core: device_pm_wait_for_dev() papers over self-companion
>   DT bug
> - [Low] PM: core: missing Fixes trailer for device_pm_wait_for_dev()
>   deadlock fix
> --
>
> commit 5ff73b0e5039a3b4e0f21b35ef7f4e433f37c17b
> Author: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> > PM: core: Do not wait for a device's own completion
> >
> > device_pm_wait_for_dev() waits on the completion of @dev when the
> > subordinate has async suspend enabled.  That completion is signaled onl=
y
> > after the PM callback of @dev returns, and dpm_resume() reinitializes i=
t
> > when the phase starts, so passing the same device twice waits for a
> > callback that is still running:
> >
> >   resume of D                      device_pm_wait_for_dev(D, D)
> >   ----------                       -----------------------------
> >   device_resume(D)
> >     device_lock(D)
> >     resume callback
> >                                      dpm_wait(D, async =3D true)
> >                                        wait_for_completion(
> >                                          &D->power.completion)
> >     /* returns only here */
> >     device_unlock(D)
> >     complete_all(&D->power.completion)
> >
> > The wait has no timeout and device_resume() holds D->mutex across the
> > callback, so the resume never finishes and D stays locked for the rest
> > of the transition.
> >
> > ehci_platform is the only caller in the tree that can build this pair.
> > ehci_platform_resume() takes the companion of its controller from the
> > device tree and passes it to device_pm_wait_for_dev() together with the
> > controller.  A "companion" phandle that points back at its own node
> > makes both arguments the same device: of_parse_phandle() returns the
> > node and of_find_device_by_node() returns the platform device that is
> > being resumed.
> >
> > Return without waiting when both arguments are the same device.  A
> > device cannot depend on a completion that is signaled only after the
> > callback it is running returns, so there is nothing to wait for.  The
> > other two callers, in usb/core, always pass two different devices.
> >
> > If two EHCI controllers name each other as companions, their resume
> > callbacks can still wait for each other's completion because the device
> > pointers differ.  One option for ehci-platform would be to skip the
> > wait when the companion is another EHCI controller that points back to
> > the first.  This would preserve the existing resume ordering between
> > EHCI and OHCI companions.
> >
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> [Severity: Low]
> Since this fixes a deadlock in device_pm_wait_for_dev(), should it carry =
a
> Fixes tag such as:
>
>   Fixes: f8824cee405c ("PM: Allow device drivers to use dpm_wait()")
>
> or:
>
>   Fixes: d4d75128b8fd ("usb: host: ehci-platform: fix usb 1.1 device is n=
ot connected in system resume")
>

No in-tree DT describes a companion phandle pointing at its own node, and
the helper has never supported that case, so this is a guard rather than a
repair of a specific commit's change.  I'd rather not attach a Fixes tag.

> > diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
> > index 88a31e09e4f3f..16506c1fac8bc 100644
> > --- a/drivers/base/power/main.c
> > +++ b/drivers/base/power/main.c
> > @@ -2401,9 +2401,15 @@ EXPORT_SYMBOL_GPL(__suspend_report_result);
> >   * device_pm_wait_for_dev - Wait for suspend/resume of a device to com=
plete.
> >   * @subordinate: Device that needs to wait for @dev.
> >   * @dev: Device to wait for.
> > + *
> > + * A device that resolves to itself is not waited for: its completion =
is
> > + * only signaled after the PM callback that is running right now retur=
ns.
> >   */
> >  int device_pm_wait_for_dev(struct device *subordinate, struct device *=
dev)
> >  {
> > +     if (subordinate =3D=3D dev)
> > +             return async_error;
> > +
> >       dpm_wait(dev, subordinate->power.async_suspend);
> >       return async_error;
> >  }
>
> [Severity: Medium]
> Should a self-referential "companion" phandle be rejected in
> usb_of_get_companion_dev() instead of being silently ignored in
> device_pm_wait_for_dev()?
>
> A device cannot be its own companion, and leaving usb_of_get_companion_de=
v()
> to return the caller's own device when node =3D=3D dev->of_node leaves ot=
her
> consumers broken for the same malformed device tree.  For example, in
> ehci-platform.c, quirk_poll_rebind_companion() unbinds companion_dev from
> inside quirk_poll_work():
>
> drivers/usb/host/ehci-platform.c:quirk_poll_rebind_companion() {
>         ...
>         companion_dev =3D usb_of_get_companion_dev(hcd->self.controller);
>         if (!companion_dev)
>                 return;
>
>         device_release_driver(companion_dev);
>         if (device_attach(companion_dev) < 0)
>                 ehci_err(ehci, "%s: failed\n", __func__);
>         ...
> }
>
> When companion_dev is hcd->self.controller, device_release_driver() runs
> ehci_platform_remove() (which only does a non-synchronous
> cancel_delayed_work(&priv->poll_work)) and frees hcd and ehci while
> quirk_poll_rebind_companion() is still running, leading to a use-after-fr=
ee.
> Similarly, renesas_usb3_role_work() calls device_release_driver() on the
> companion stored in usb3->host_dev, which calls renesas_usb3_remove() on
> itself and deadlocks in cancel_work_sync(&usb3->role_work).
>

Agreed.  The value is produced there, and ehci-platform's rebind quirk and
renesas_usb3 hit the same phandle with a worse outcome (unbinding their own
driver).  I'll move the check into usb_of_get_companion_dev() and repost;
please drop this version.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201072944.73=
205-1-ziyuzhang201@gmail.com?part=3D1

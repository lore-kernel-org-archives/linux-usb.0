Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124148;
	b=kPcEwg3soj/oPzBdY0xluWIjRrApwUHZBvr59gbXtFR0RfRiX6BfaSwnD7v3D2EGAp+C
	 k8lEOSLMCqhnsW+QgYeCAgP7+WeRH+IoAgB/wXKWCAPUeq3HcCewoVnz77b1bwfUmSNIK
	 nPKBziR1f+b2Gkx5pUXRCuohnvxbrQbC0cjeB0dafuVd9t/7At7In66kyYZQ4SGq/qzYn
	 hIZQ9tueqHPpQX1dkCNUiameDVhh7tHQiMNEUlxJQj2YmHAPwu9uPerCdDHQ688vzVFvq
	 omBll+nmOLLPYX6XPdWFQHl0Xq58Nu8XmaGUfe+FyewBtSzVWb3xZ+NhF1/iNwspfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oeBuIJK04KMT/CzlItjo8QqNnoPQhYZwrbQo0WRg/Ag=;
	b=gKQwRuRsmETb5xjXrzSLFtUanrpXfCCfCyrMJQ1ceQD7b5Rgx144tsd0p7hJq1oJM+D7
	 CdLgDDrtdcHa/f1EeehVyJS2dTsHhTO9BgCrLwga1TDK0F9Iz+WtqSKAdyQBuwzygU0EC
	 CpYn9vRQzx02MTRnMqM/EgXYXYCztcWypSll1Ng2yq69o6GuCdTEGYWUELBtuO3VGnWRB
	 +VYWkynfGqOPG0I1VXbEiI7m0WkI5LwyMmF2hf29vb3jvHtBfO//ZnUaGO+AQDd0sPffp
	 DRdepl7o4rZMnAoCBizR98mL7SgFdPf10TKnbzI2XybkODJqmsCt+n/FGSz6zm1hDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxk88Te2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F7A606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxk88Te2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86BFB1F000D9;
	Thu, 24 Dec 2026 14:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798124147;
	bh=oeBuIJK04KMT/CzlItjo8QqNnoPQhYZwrbQo0WRg/Ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lxk88Te2VjyDLKgk0YcFhTi42bBaRw5bhvq3zqp1tHtOZ2XwK4VTeXuq0L11d5hAE
	 p6dlfUtDOqrc4gfrt8neIndu1SZSlpnunz948MqwEGIqFiLRcvORLluRSi3KUGSubm
	 coJf+9v23SCmszEOyt4gazcmsoqTt5qiqGOzzLXF+fcAa+kEg2Y935e6rcQ0Hg1Lb9
	 G+Vs5O/lrAGkYYNDyes/IemJv5LrfLRgayiw+EGbukdnHFn73gIRmd3YMUMCxkALlL
	 AThkbdqdegOCQReGBpm4se5e3pd/SgzTUqgp5+DhBuT7rZORkQbnv5x7lCPcqhq51i
	 jbMYBoAgR5B4A==
Message-ID: <sashiko-outbox-287453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: Detach descriptor and string buffers
 before free
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224144418.1087-1-zeroxjacks@gmail.com>
References: <20261224144418.1087-1-zeroxjacks@gmail.com>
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
Date: Thu, 24 Dec 2026 14:55:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_fs: ffs_data_clear() leaves ffs_eventfd
  undetached
- [Low] usb: gadget: f_fs: missing Fixes trailer for concurrent teardown
  bug
--

commit 17bc0c91c6461a92f37c0653c57fcd0a7c52f4e4
Author: Ibrahim Zain <zeroxjacks@gmail.com>

> usb: gadget: f_fs: Detach descriptor and string buffers before free
>
> ffs_data_clear() may run concurrently from reset work and filesystem
> teardown. It reads raw_descs_data, raw_strings, and stringtabs from
> ffs_data and frees them without clearing the fields first, so a second
> caller can free the same storage. raw_descs points inside
> raw_descs_data and must be cleared with its owner.
>
> Detach raw_descs_data, raw_descs, raw_strings, and stringtabs under
> eps_lock, then free the local pointers after dropping the lock.
>
> The later null assignments in ffs_data_reset() remain.
> __ffs_data_got_descs() and __ffs_data_got_strings() install these fields
> under ffs->mutex, while reset does not take that mutex. An install
> racing the later reset assignments can still leak a newly allocated
> buffer; that separate install/reset synchronization issue is outside
> this patch.
>
> Previously reported testing used commit 36727e33dc6a
> ("myri10ge: fix arm64 build error") with KASAN_INLINE. With a
> diagnostic delay, reset work and filesystem teardown produced a
> double-free without the change. The same overlap completed without a
> report in three patched boots; this is not a statistical result. In a
> pristine QEMU microvm run, 39 boots and 1,199 unmounts completed without
> a KASAN report. This review did not rerun those tests.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

[Severity: Low]
This fixes a concurrent teardown bug and is tagged for stable.  Should
this include:

  Fixes: 18d6b32fca38 ("usb: gadget: f_fs: add "no_disconnect" mode")

> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/func=
tion/f_fs.c
> index d003f85156b0e..0158800ede2ba 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -2317,15 +2317,32 @@ static struct ffs_data *ffs_data_new(const char *=
dev_name)
>  static void ffs_data_clear(struct ffs_data *ffs)
>  {
>  	struct ffs_epfile *epfiles;
> +	const void *raw_descs_data, *raw_strings;
> +	struct usb_gadget_strings **stringtabs;
>  	unsigned long flags;
> =20
>  	ffs_closed(ffs);
> =20
>  	BUG_ON(ffs->gadget);
> =20
> +	/*
> +	 * Detach every resource under eps_lock and free the local copies only
> +	 * after dropping it. ffs_data_clear() can run concurrently from the
> +	 * reset work and from filesystem teardown, so a resource that is freed
> +	 * without being detached first can be freed a second time by the other
> +	 * caller.
> +	 */
>  	spin_lock_irqsave(&ffs->eps_lock, flags);
>  	epfiles =3D ffs->epfiles;
>  	ffs->epfiles =3D NULL;
> +	raw_descs_data =3D ffs->raw_descs_data;
> +	ffs->raw_descs_data =3D NULL;
> +	/* raw_descs points inside raw_descs_data: drop it with its owner */
> +	ffs->raw_descs =3D NULL;
> +	raw_strings =3D ffs->raw_strings;
> +	ffs->raw_strings =3D NULL;
> +	stringtabs =3D ffs->stringtabs;
> +	ffs->stringtabs =3D NULL;
>  	spin_unlock_irqrestore(&ffs->eps_lock, flags);
> =20
>  	/*
> @@ -2343,9 +2360,9 @@ static void ffs_data_clear(struct ffs_data *ffs)
>  		ffs->ffs_eventfd =3D NULL;
>  	}

[Severity: Medium]
Should ffs->ffs_eventfd also be detached under eps_lock?

Despite the new comment stating that every resource is detached under
eps_lock, ffs_data_clear() still reads ffs->ffs_eventfd, calls
eventfd_ctx_put(), and clears it outside the lock.

When ffs_fs_kill_sb() and ffs_reset_work() run concurrently with
FUNCTIONFS_EVENTFD, both callers can call eventfd_ctx_put() on the same
ffs->ffs_eventfd for the single reference from __ffs_data_got_descs().
That underflows ctx->kref, causing a use-after-free or double free.

Detaching ffs->ffs_eventfd into a local variable under eps_lock and
calling eventfd_ctx_put() after unlocking would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224144418.1087=
-1-zeroxjacks@gmail.com?part=3D1

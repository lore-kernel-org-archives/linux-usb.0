Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708930;
	b=Knx/0OTOmToOOnp3MOuGOnJtzEmI/podBftukzZhfYttEM65d8KoekHZtUdRGWWxzzqC
	 hw5r7BcxzTmetaBo+QcSMv7ZUWGKTo7j7rvgdYoJSKN8h02YvyHosvGZTwiwkjqYs1zv/
	 jbItqWZJov31k6QbZDk3SrrMJdN3qKjC+CgQeNKMWBu4W35qNIC35+DduTmRTG875WZ5C
	 TblKAr8xCJbwFH29OXACTvFWogAhewEC+xwI/JRZU3g542okbEXDMZvUxdP6yWcH1p3mJ
	 Oxn63iwPVayZQVmSTSCVTK4oIwkJ6c/++AesDW1CgXvBZzpBgSClzUEkras9+QSFsXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tbElof17XkGHcO1w5n9IRkZ+EaCGSOpziY7wch7EwKg=;
	b=ScYYXWp+V7TA20muw8g3z7m1gVWhkT2EoE3K5x0JD06Avi5TrJxDR0mRCkIAO/WW8Egp
	 EW3v85H4EtwxQY6sDxN6d8K9GNhl1bcLLhw+uO9yvBy87YFi80XGLwGAQlUk8/3qYp0eN
	 HZIevMEQg23bzccdldSj1ODa9fP9h5HQUBCF9ftZZ5ZKhZe8kVW4tdxkbu2/NR2nWWFbo
	 XfsZggDu8M6F5kvcBdkhAKOmFGPPeJDP6BH33Ygv49+D8EqArJ0nSgUNhMAq5wI8aL2oM
	 OtN+k4jMIEIc312/spw8kysRvrFWtcjuVd8yfzpHMZIx4gOR2TTQzbCEkIPTyI0a5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUq17Y+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40402606A690
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 09:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUq17Y+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24371F000DA;
	Thu, 31 Dec 2026 09:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708929;
	bh=tbElof17XkGHcO1w5n9IRkZ+EaCGSOpziY7wch7EwKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUq17Y+11W7pLtNesIUhF1sl1LIuxHVgWKSXYMblWptEAKN531xTtcAQpnK42L9Vl
	 LAgin6zH6nhk29myP6IDIpDdNncZ0Dy8Od0Ezh8QJEDmvUWPNhZVr6R5ZQe+8K+4Iu
	 WpthZRPEWGIK8g/TOlUz0R8kI2lo+/ET5OCYhY6lgvMQN7WcxX2Btp4Lh9mkLZyXtH
	 FuT1mJo6yAM0llEI7sRJg3GSzfeReYSg40JlXPpV3uvAByEdsvk/7IuViyHpcBnTtY
	 OPoQleLA0YB/HaDrWxdYRjUfqOkmV1fErSy/7NBDYzGAh/vgnEZPbXclPauRlbff5m
	 HztsDCh6CUO4Q==
Message-ID: <sashiko-outbox-293774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: fix use-after-free of the gadget in
 ffs_closed()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WWnEn2l0IFR1cmFu?= <yigitturan29@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231090551.1196677-1-yigitturan29@gmail.com>
References: <20261231090551.1196677-1-yigitturan29@gmail.com>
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
Date: Thu, 31 Dec 2026 09:22:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: f_fs: ffs_lock does not pin gadget item in
  ffs_closed()
--

commit a41343fffebe2f451c9549b92374e12c54081da6
Author: Yi=C4=9Fit Turan <yigitturan29@gmail.com>

usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()

This commit takes a config_item reference on the parent gadget in
ffs_closed() before dropping ffs_lock, and releases it after
unregister_gadget_item().

> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/func=
tion/f_fs.c
> index d003f85156b0e..b73cffe13f35f 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -4459,11 +4459,14 @@ static void ffs_closed(struct ffs_data *ffs)
>  	    || !kref_read(&opts->func_inst.group.cg_item.ci_kref))
>  		goto done;
> =20
> +	/* The gadget can be removed as soon as ffs_lock is dropped. */
>  	ci =3D opts->func_inst.group.cg_item.ci_parent->ci_parent;
> +	config_item_get(ci);
>  	ffs_dev_unlock();
> =20
>  	if (test_bit(FFS_FL_BOUND, &ffs->flags))
>  		unregister_gadget_item(ci);
> +	config_item_put(ci);

[Severity: Medium]
Can config_item_get(ci) and config_item_put(ci) still hit a slab
use-after-free on struct gadget_info while ffs_lock is held?

CPU0                    CPU1                   CPU2
----                    ----                   ----
                        configfs_symlink()
                          get_target(ffs.x)
                            config_item_get()
ffs_closed()
  ffs_dev_lock()
  ci =3D ...->ci_parent
                                               rmdir(functions/ffs.x)
                                                 unlink_obj(ffs.x)
                                                 function_drop()
                                                 config_item_put()
                                                 (ci_kref -> 1)
                                               rmdir(g1)
                                                 gadget_info_attr_release()
                                                   kfree(gi)
  config_item_get(ci)  <-- use-after-free
  ffs_dev_unlock()
  config_item_put(ci)  <-- use-after-free

ffs_lock only blocks ffs_free_inst(), which runs when ffs.x's ci_kref
reaches zero.  A concurrent configfs_symlink() targeting g1/functions/ffs.x
(for example from another gadget's config directory) takes a transient
reference in get_target() without holding g1's inode locks or ffs_lock.

While that reference is held, rmdir(g1/functions/ffs.x) unlinks ffs.x under
su_mutex and drops its ci_kref to 1 instead of 0, so ffs_free_inst() is
skipped and rmdir(g1) immediately frees gi.

Because rmdir(g1/functions/ffs.x) requires no symlinks, FFS_FL_BOUND is
clear here.  Before this patch ci was not dereferenced in that state, so
unconditional config_item_get(ci) and config_item_put(ci) introduce slab
use-after-free writes on unbound FunctionFS instances.

If unlink_obj() clears ci_parent between the check and the dereference of
ci_parent->ci_parent, ffs_closed() can also hit a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231090551.1196=
677-1-yigitturan29@gmail.com?part=3D1

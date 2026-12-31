Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736625;
	b=Asl0B0zl7DPtlC/XUQItS6t/KmSgQ5CBNgniXKLnWYhxblqrlGwRnBuAQhBJJUskrYJ5
	 VM48Y8kEv3PzB92TxPiMFcaJr55ZwPxVHFX3/a9ICh68Mu/7AqbB+peG1+qBPyQhnxxmQ
	 jQ5MY2jXcwFwEHWmaYqkbj0Ii5GaN/MeKGIlGqXzQHjrGRa/TQGXxv3vZ19RsLJIRnHj+
	 JwDHkp7NTBPDS53wP5qlHzMkdDcTP3KsmhV/+LLXdZlZhCyd3Ua+KSAUCs2dvifnWnpt7
	 SDOzbKndD/J1aPxvXBN9n+P514a9sont4L8V4yyo2+q9w8MMXkJIQmm6TNGzbjbviyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tfKWTZE/am5ajBW71RwG9qWyUZN6R77xUB6/MZO6d/M=;
	b=kcpdIANBxTF+ojkUe5Fo2ocOR2FMt+hPMxXMnMS8BgX7bzWhT3TBogKR+tOPMsE7RgaR
	 1cGtuucAsPxRSORkXbiJqV5Em+bNUbr7K9CkkYV6HunYxa9GblAXTb4XBLy+AN2SpxQJU
	 Q/PKJFK4mxcvKgP89ziX3fIOVsJUyiIG4hzY4/eJkF7R6EQwMuMnW2pJoPFG07THFiThr
	 TG2+cv9wXU50jk0DKYRx3l1LMqjuF/3GYoewW1Oty8beIPojofSxxG1IQlYDZLeoHnrCx
	 aif1Q2Px8Zn1RxsEeJYM588vHq2yuKte4lPwENgwulZJv1OjxQ8dfWgrXxa1HtWq2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR8QFKNP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A82606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 17:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR8QFKNP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8B41F000CA;
	Thu, 31 Dec 2026 17:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736624;
	bh=tfKWTZE/am5ajBW71RwG9qWyUZN6R77xUB6/MZO6d/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CR8QFKNPUkfP2EtPAxG/7bXU5DoXFFGKsH4Dc/W+nQhHWg8Y5D26HYNiVIEyfTMoX
	 lLNNkCAIo1l5wOfaLprPA9qZC2ZXS4S4ZO4XEK6KmdVVejwVsCLOycp+Yh+yzoM6ej
	 XPPDm5zEkpsuxmhtJ6yN5KKO/BpLolVmzfOlS3mbapg0l1FLHmeWjiWhSyVkR9XwrD
	 EEzpjziwmqWhENY9SgUhUT/Les6NwdPLPpItmxHkjb6S4/9MYVigcD90BLehM0Hahe
	 5idVhflEHixhYfH9OUidKrJC6iDq7WOLUkzzScJe+1J58B9wCKAYeX4crpVvsp/feB
	 ZWli4SI1wQJVg==
Message-ID: <sashiko-outbox-294105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of the gadget
 in ffs_closed()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WWnEn2l0IFR1cmFu?= <yigitturan29@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231164500.1689300-1-yigitturan29@gmail.com>
References: <20261231164500.1689300-1-yigitturan29@gmail.com>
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
Date: Thu, 31 Dec 2026 17:03:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_fs: unmarked store to ci_parent races with
  READ_ONCE()
--

commit 492798456a8e3c16fb9b87fbaf3e0fe99bb7e018
Author: Yi=C4=9Fit Turan <yigitturan29@gmail.com>

usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()

This commit stores a reference to the configfs gadget item in struct ffs_da=
ta
under eps_lock at bind time and releases it on unbind, so ffs_closed() can
take its own reference before calling unregister_gadget_item() outside
ffs_lock.

> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/func=
tion/f_fs.c
> index d003f85156b0e..3d2228439d210 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -2380,22 +2380,80 @@ static void ffs_data_reset(struct ffs_data *ffs)
[ ... ]
> +static int functionfs_claim(struct f_fs_opts *opts, struct ffs_data *ffs)
> +{
> +	struct config_item *parent, *gadget_ci =3D NULL;
> +	int ret =3D -EBADFD;
> +
> +	if (!opts->no_configfs) {
> +		/*
> +		 * rmdir of the function can clear ci_parent under us while
> +		 * symlink() is between allow_link() and create_link(). The
> +		 * parent is part of the gadget, which stays around while it
> +		 * is being bound.
> +		 */
> +		parent =3D READ_ONCE(opts->func_inst.group.cg_item.ci_parent);
> +		if (!parent || !parent->ci_parent)
> +			return -ENODEV;
> +		gadget_ci =3D parent->ci_parent;
> +	}

[Severity: Low]
Does this READ_ONCE() on ci_parent race with an unmarked store in configfs?

When a concurrent rmdir removes the function, configfs_rmdir() ->
unlink_group() -> unlink_obj() in fs/configfs/dir.c clears item->ci_parent
with a plain assignment ("item->ci_parent =3D NULL") under subsys->su_mutex.
Without a matching WRITE_ONCE() in unlink_obj(), this triggers a KCSAN data
race and does not prevent store tearing on the write side.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231164500.1689=
300-1-yigitturan29@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057248;
	b=PD4kAxKDkphDidurcX4Ob2ATE1TZmsZa9d0m5kWyn9mtLZA/IJn5t8LyyhVIUoWJmXdy
	 IXooSYkx+RIK9LI71vCIdcEjyYwq/thh/2ITdhdGpP8Hw9BGuKqydpoBQB96ZS8yjhLy1
	 0H/614VKTtEaF5XxBTTkznmZ8c5Elt1q3JV2gbHarfYjE65R1MHHQJdYigaE4jle8GX4U
	 GmgZnSnTCx3uAkvu3RKMx5sLjP6WFDzvXhh3r0duRlloOfGVqNPJ5fbz7tOy1ccCczKaN
	 xTxklUchLucqcqEqgRLnbQNIpOpXtWi/vSSUVbGzkvsQEE9s81Fqb7XR2b+sJ+V0nyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OvdJe+XGdxV5NVte6UcPd0KQIIHFb6g34BjNMxoIfiA=;
	b=oR62JcgiG0MMfXoAY0yeq+6HNwby+RCXCaeBQPSnIqHw1plXsv34fZQ+7BeMBYhBBw20
	 gbFwf1nTc6G2nLXL4VLzGvet+YsULOsfCJT8tfmIdsDZHfBu9mTipmAVUCpPb2a2dR5S5
	 m6WJgcztt0llVVL5AigF5aLCc1J+GmGM87TlDlNHIc2WuMkb23UMYdUW5oAP6vhoPXeA5
	 uzEyA3KziBrrZWRHUqO2xu5jdIKNXNP98X5sM0t3ckD+mfNvelKmriPAxoZxeah3LS5Im
	 YWviN3MlNP8baws2H2UZ04vAWtozuyo2oFJYn5siFYjd8YX5ujD2VULR0W52gnX+SKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHvzmFKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA3606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHvzmFKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7332F1F01566;
	Sat, 12 Dec 2026 06:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057247;
	bh=OvdJe+XGdxV5NVte6UcPd0KQIIHFb6g34BjNMxoIfiA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LHvzmFKzjRWTIC75n/57E65F2R8vpZchlbvTlhqrPdFoArslIxBXSI3EQpHGY7YFR
	 +SUrV4ppzE6Io5ejXzt+nfQYBB8dsCIBM6tt1dH8RPE5KBmK1JGJcLe6bzUvhMYMev
	 j31RMeArt4re/02gzuFwTJIy/+ohDrXa85ANIQ7zjTNOMsv8VjyyeOXspFqVwOBxfy
	 xE5yV/LeTRboT2WgNYVLq9k61CQH1eRfnxI+EhV2nEx1fqP1idOuM4Vk6FygybSzOT
	 SQoMwesak+J2iXzU7YxPoEFR0IQaqHYZhb7MK8BTxGbvWBkHcSiKjV9dvj6T5+tz+R
	 h5GlexkhKAKaA==
Message-ID: <sashiko-outbox-265126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_tcm: don't hold tpg_instances_lock
 across configfs_depend_item_unlocked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, linux-usb@vger.kernel.org
In-Reply-To: <20261212060950.1928521-1-listout@listout.xyz>
References: <20261212052340.1858591-1-listout@listout.xyz>
 <20261212060950.1928521-1-listout@listout.xyz>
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
Date: Sat, 12 Dec 2026 06:34:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_tcm: unpaired READ_ONCE() on cg_subsys races with
  configfs
--

commit ad0ce8ff743b361e3b5e9ae9167245c2b42eb6ea
Author: Brahmajit Das <listout@listout.xyz>

usb: gadget: f_tcm: don't hold tpg_instances_lock across configfs_depend_it=
em_unlocked()

This commit pins the function instance, drops tpg_instances_lock before
calling configfs_depend_item() with a cached subsystem pointer, and
revalidates the slot after re-acquiring the lock.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..6bbff8a6b71b5 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -1691,18 +1692,53 @@ static struct se_portal_group *usbg_make_tpg(stru=
ct se_wwn *wwn,
>  		if (!try_module_get(opts->dependent))
>  			goto unlock_inst;
>  	} else {
> +		struct configfs_subsystem *subsys;

[ ... ]

> +		subsys =3D READ_ONCE(fi->group.cg_subsys);
> +		if (!subsys)
> +			goto unlock_inst;

[Severity: Low]
Does this READ_ONCE() on fi->group.cg_subsys have a data race with
unmarked stores in configfs?

usbg_make_tpg() holds tpg_instances_lock here, not
gadget_subsys.su_mutex.  During a concurrent configfs_rmdir(),
unlink_group() in fs/configfs/dir.c clears group->cg_subsys with a plain
store before tcm_free_inst() takes tpg_instances_lock.

The same happens in link_group() during configfs_mkdir(), after
function_make() -> tcm_set_name() has already set opts->ready.

Under KCSAN this triggers a data race report.  Pairing the READ_ONCE()
with WRITE_ONCE() in unlink_group() and link_group() would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212060950.1928=
521-1-listout@listout.xyz?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053931;
	b=OPOjbIvbmjdCVQHd87RjKdkGubk1MeMaCEA8pDGcuvPHlxD74odxelZj9Qnd57n/dRXB
	 lBuw2maij0YsjgX0PjRwTMlAuIRdo01KmW3kYvAzBn4067aSX18TjSz7iYdIRaileqjna
	 I9UCxLeMyGnCDl8I1to4PWe5i37tKrT7PsVv1ESXZj60c6aXMUcgOm/cd1pb6ZA/WEV84
	 pZ30dyAiN8z6xHzwUTifRXadxOb39Wfr8lXwv9bxZAZIlJpZyBqS61FJj3/SeR4LGIuD6
	 khKWQLAaRw6s3g9IG60whqV2s1rI/Sq6blDrvlGTClpLEibCUzHpNObDcYSoppcsoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lFPVXn25nRK9/ERzHcwpRCRVV5yRPS+01U/FNdLChOg=;
	b=Y6puyqfk/nAC+XKLk8ST2XFGuZlVUrBw7Shf/zvH3o2IUe+gZqgYNjsRslmpjnJFfXiG
	 N0S6ADvmN1E1EC56VLZhDCffLLTEr4JdLa2bLGXBf1xW1hi0aOmXb12Ud6ZrQ9vyZeWpg
	 HspcjyhRhZ1ob6vJR3sOPPrngYvyeI6YA+gBzl/FTomy9x6k/FFw02L5RTT/7uuAWHlq+
	 bgwkhh9RwF6aKBJ0yb7q0GnSuD75WgqsDrXxNLTCfnx4fQqNIm35U6H9tWizKZkuyItah
	 XcS/BjVkPwphi5+Suk4tJjA6EJ1oazcMaeH0Sx8UKDbEPjN9XAxR2O641MUuEQbUxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUTmfqVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9791606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUTmfqVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401911F00936;
	Sat, 12 Dec 2026 05:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053931;
	bh=lFPVXn25nRK9/ERzHcwpRCRVV5yRPS+01U/FNdLChOg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CUTmfqVdFeehc7fPp9jRpjnWSkmmMcUPlzx5dH/mpVETdwReritBsMylIOtMep14S
	 ocgb6CxFK3Vx4N6x+/7Oo8bKvk0UTnoWXvPZys3Z1vgQYOE/x9mRysh+neFd2aggrA
	 5cCBHz6sMYmxMTsMJjJlSTJfI3B2P41677OZFG9afzGFAiR+oxkttiMRxFngrFpYDb
	 KSM20A9t4/GFJjzifnsMKkecdP1FVBnT2vDTvPB2MX5N4L5By8Hgu5NIsOhfdpP26P
	 usyg6CKiXkhO5pf5HFtoobDchl0mQEXxkbxO92bFtGsxzJbzLE5KPxoqcXIJsCCQSE
	 15TR6hAZo/Y7w==
Message-ID: <sashiko-outbox-265096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_tcm: don't hold tpg_instances_lock
 across configfs_depend_item_unlocked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, linux-usb@vger.kernel.org
In-Reply-To: <20261212052340.1858591-1-listout@listout.xyz>
References: <20261212052340.1858591-1-listout@listout.xyz>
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
Date: Sat, 12 Dec 2026 05:38:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: f_tcm: parent gadget_info UAF in usbg_make_tpg()
--

commit 8094e8cd513213b2671a15132b347fdfcb89f2a5
Author: Brahmajit Das <listout@listout.xyz>

usb: gadget: f_tcm: don't hold tpg_instances_lock across configfs_depend_it=
em_unlocked()

This commit drops tpg_instances_lock around configfs_depend_item_unlocked()
in usbg_make_tpg() by taking a temporary config_item reference on the
function instance and revalidating the slot afterwards.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..478d23cc7a887 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -1694,15 +1695,36 @@ static struct se_portal_group *usbg_make_tpg(stru=
ct se_wwn *wwn,
[ ... ]
> -		ret =3D configfs_depend_item_unlocked(
> -			wwn->wwn_group.cg_subsys,
> -			&opts->func_inst.group.cg_item);
> -		if (ret)
> +		if (!config_item_get_unless_zero(&fi->group.cg_item))
>  			goto unlock_inst;
> +		mutex_unlock(&tpg_instances_lock);
> +
> +		ret =3D configfs_depend_item_unlocked(wwn->wwn_group.cg_subsys,
> +						    &fi->group.cg_item);

[Severity: Medium]
Can this cause a use-after-free of the parent struct gadget_info in
configfs_depend_item_unlocked()?

Pinning fi->group.cg_item only defers tcm_free_inst(); it does not block
configfs_rmdir() on functions/tcm.<inst>.  Before taking any lock,
configfs_depend_item_unlocked() reads parent =3D target->ci_group (which
points to gi->functions_group) and walks its ancestors.

CPU0                                CPU1
usbg_make_tpg()
  config_item_get_unless_zero(fi)
  mutex_unlock(&tpg_instances_lock)
  configfs_depend_item_unlocked()
    parent =3D target->ci_group
                                    configfs_rmdir(functions/tcm.<inst>)
                                      unlink_group() -> unlink_obj()
                                        ci_group =3D NULL
                                        config_group_put(parent)
                                      /* kref > 0, returns 0 */
                                    configfs_rmdir(<gadget>)
                                      gadget_info_attr_release()
                                        kfree(gi)
    parent->cg_subsys  <-- use-after-free

Previously, holding tpg_instances_lock without an extra kref kept a
concurrent configfs_rmdir() on functions/tcm.<inst> blocked in
tcm_free_inst(), preventing removal of the parent gadget.  Now rmdir
returns 0 while CPU0 still dereferences parent->cg_subsys.

In addition, if unlink_obj() clears target->ci_group to NULL after
tpg_instances_lock is dropped and before configfs_depend_item_unlocked()
reads it, parent is NULL and parent->cg_subsys triggers a NULL pointer
dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212052340.1858=
591-1-listout@listout.xyz?part=3D1

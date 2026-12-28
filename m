Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449042;
	b=Vwtzc9I4aOczpK/nXWNK/hLfvXVkCpz5nUPUd0AT2EhayhULiapZ9r6m7qmcRfmsluIQ
	 ClNNUenZ6p3MOFV7KF1USF+rXZ4/gIS1IrpLVRHGwMBSFDR3P0viMP+5hCQJPVxc53WwH
	 I8YgEsjf/SiMlf5hI+M4gku7B4vNT2cWflsKbA6TrsCfXNmPJ464u4uoZJNmZLTF8Qj/y
	 haqvkhpce2P1+fSIO5A0695apnRbAKrSywNTxriT5MPftcl8Xl+JsF4lArO5TcTheUsvW
	 f4oqsanEYUlTy2tmeUK+3kY57QuJqiM7arE/T3ur8edeHwjuc5Me3DqwVRJ696cCKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/48Qmr26ai+w+zk2+JE3MTEyQuwWQklzLTZC0CEtYw=;
	b=e/e8YoWjDC8eC+E5SNBbocWLy1zPqFnB6ZK+AzmV3nQevpGMPqh2Ta7VO/kSy90q8Me1
	 cwxim7tB5G6cF2mzuT7HfWFoPRUnNK6MgdTDInrUHpL78XE8zXF7pbZ2kVA0gYO0FFho/
	 71alZ14Hcv0UHPWr14AZMpR1W91Oucf/XX5BODMbq/6FJtPzkAmygoMN3Kutlg6KJ0ziE
	 fp8+X2+LfLLcPQiJbX9Nt430HrG02TLMGncAFsLqGoGmNFmD3LSIlj8ZcvJnOwzPV+sDp
	 1WJiJCnBdzitks5+7Y9iPnp6hJMvE/g6qn/rUSS5UfLcy5LqH4a81O9fKa/DCZyQyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLwDXrPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52115606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLwDXrPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63871F000DC;
	Mon, 28 Dec 2026 09:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449041;
	bh=p/48Qmr26ai+w+zk2+JE3MTEyQuwWQklzLTZC0CEtYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLwDXrPcLZWGecVVFwN+Z4jnnwoh8lAo0+MyMQz5E4R6N0hrcT2i522WZfFEbnJwS
	 lk/Dxn4kckN7LnV6l8hFR899peNapkuQ15bq/PVbQd93nTxe/ixN+jTrZgyvKAl8nz
	 RnODlc7d4uW/ddURHzGJXtcK57bNwCi6Zbk16jIS2kHuCn1QpOtKY9uQZpZAz4TxDb
	 AYFBnfCWQBUdPVC0aiwaewDYL8WVoSLlTveRWYil3kqCJ67I+ADddM/2dUnyCEqf8c
	 YSbfnzUmib/yodRPdAT3EB/3FVEgNgk2BBveu37nQ/7sJC2JpjcLTAAMQ1E0r6bScL
	 Z6BNUwcqUN02A==
Message-ID: <sashiko-outbox-290178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: protect cdev.configs with
 gi->lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wencong Xu" <xuwencong2003@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_BA2A4918ED55FFB056326109EB005BAFB10A@qq.com>
References: <tencent_BA2A4918ED55FFB056326109EB005BAFB10A@qq.com>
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
Date: Mon, 28 Dec 2026 09:10:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: configfs: leak of ci_name on error paths in
  config_desc_make()
--

commit c4860140af4497b9d8a27b9289ceb0e6626be2ae
Author: Wencong Xu <xuwencong2003@foxmail.com>

usb: gadget: configfs: protect cdev.configs with gi->lock

This commit acquires gi->lock around usb_add_config_only() in
config_desc_make() and rejects adding configurations while bound to a
UDC.  It also moves cfg->c.list removal under gi->lock in
config_desc_drop() after unregistering the gadget if bound.

> diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
> index cd574a6698e40..f10b4f961b142 100644
> --- a/drivers/usb/gadget/configfs.c
> +++ b/drivers/usb/gadget/configfs.c

[ ... ]

> @@ -748,7 +747,14 @@ static struct config_group *config_desc_make(
>  			&gadget_config_name_strings_type);
>  	configfs_add_default_group(&cfg->strings_group, &cfg->group);
> =20
> +	mutex_lock(&gi->lock);
> +	if (gi->composite.gadget_driver.udc_name) {
> +		ret =3D -EBUSY;
> +		mutex_unlock(&gi->lock);
> +		goto err;
> +	}
>  	ret =3D usb_add_config_only(&gi->cdev, &cfg->c);
> +	mutex_unlock(&gi->lock);
>  	if (ret)
>  		goto err;

[Severity: Medium]
Can this leak cfg->group.cg_item.ci_name when mkdir fails with -EBUSY?

config_desc_make() allows names up to MAX_NAME_LEN - 1 (39 bytes) and
calls config_group_init_type_name() before taking gi->lock.  For names
of 20 bytes or more (CONFIGFS_ITEM_NAME_LEN), config_item_set_name()
allocates ci_name with kvasprintf(), which the err label never frees.

Moving config_group_init_type_name() and configfs_add_default_group()
after usb_add_config_only() succeeds would avoid the leak on both this
path and the usb_add_config_only() error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_BA2A4918ED5=
5FFB056326109EB005BAFB10A@qq.com?part=3D1

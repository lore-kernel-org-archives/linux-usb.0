Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040777;
	b=KUk6MHBiJ2fCil/06VlneAsx5JnZYa4KgxEEyBAl2wZfiWqSlMb/XtkTKTmXMwl25RV7
	 2VXFzhXO462iousktcXPJPapi+Vdw592n8kZnOmANSJ3YJ9bSsIznlV8/9dEI+D3eVXaS
	 Tvk4zgR+QLhns6JXXtiXo7eOP9+YTeF2/wQ99aMmBKuyo7HH8b5jrsUpUr9XLjiwLWU+c
	 YS3B8l8T9xbNYLk6LV2X6q0+8bk6TsXn8hILAVXsfSJ9QS0NVa7bBs54O3di5CESmfUnh
	 keMuz3eGzWNXBNZ69VarIssfgsL29qxNmwa2H92IH4xaUmUtJ5DjLAKXWDu9hNVVufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RrF6FJT5S/aQ69gePD9W+7XEACTxQCKYa6Ures0eY7Q=;
	b=nj+T6y6rtaX1toIAkdK4hAdIswAAnXR2zmmRmM0jE1sSlYO2UVDMKqqfdC0scwMVQNcO
	 Sialtwk/T70ImN/DLbOCHcfUDJME/oqLnX5ubpOHE4KdQdyhmw9L2EKWDeW4xBfOHShFQ
	 wC+0UjivZOcrXfflAOxed8lWrJtiYftYdWqs60jDImy4gBz1XAD7WxV1yn1iv17AOoKKH
	 6derkj+nIjorfnkVoKtTfiKjxT3jfb70xJAtqufFQPc2avWvOQZqiImx6bpj9imqy5kKr
	 5WwS4L+98kJ7wHuFcDHa/bF/9iLvN+jzsetJ3jVOLX+1p4B0GffYd4Fnqe2Fvd0oIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avor6Vsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D524606A320
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avor6Vsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF421F00896;
	Mon, 30 Nov 2026 12:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040777;
	bh=RrF6FJT5S/aQ69gePD9W+7XEACTxQCKYa6Ures0eY7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Avor6Vsp4YJLx+Zp9+zdLch53rGnFmJICWhNYa7lsxLHxoza+sHSmiufUrmugfJdE
	 yKI3gzhbOgex3ee1ppjWRQN6CpR0RqZpTvytbbjZrTisocay51m1ZQlpv62Op52sqp
	 ta8n/CWAn2L94a1/Kq1eUJOkJhFdX/0OLHn2mrvWzpA2grdvmyO2zwgabr9IRwPmg8
	 PN4uGrR58jYTM6E+vekOz7oCpW7ajY8iEAUtn46Dx4eMJmmDXC0+hu3HWXga0JSn/6
	 yDKX4eN9OsNYG7n6afDuFgmML5LYEI5Z2RLTZLgufs2iy1IWJp1qTooiLBMrzxrtd+
	 4mmy75qzhhZ4A==
Message-ID: <sashiko-outbox-241034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: rt1719: unregister the port on probe error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130120511.2139502-1-congnt264@gmail.com>
References: <20261130120511.2139502-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:12:56 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] usb: typec: rt1719: missing typec_unregister_partner() in
  rt1719_remove() [1]
--

commit 97cefb05ede16f2e4a6fcca7a0875563a9bef265
Author: Cong Nguyen <congnt264@gmail.com>

usb: typec: rt1719: unregister the port on probe error

This commit unregisters the Type-C partner and port in the rt1719_probe()
error path when rt1719_init_attach_state() or rt1719_irq_init() fails.

> diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
> index 354ecb25e9764..6e10491671886 100644
> --- a/drivers/usb/typec/rt1719.c
> +++ b/drivers/usb/typec/rt1719.c
> @@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
>  	ret =3D rt1719_init_attach_state(data);
>  	if (ret) {
>  		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
> -		goto err_role_put;
> +		goto err_unreg_port;
>  	}
> =20
>  	ret =3D rt1719_irq_init(data);
>  	if (ret) {
>  		dev_err(&i2c->dev, "Failed to init irq\n");
> -		goto err_role_put;
> +		goto err_unreg_port;
>  	}
> =20
>  	fwnode_handle_put(fwnode);
> @@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
> =20
>  	return 0;
> =20
> +err_unreg_port:
> +	typec_unregister_partner(data->partner);
> +	typec_unregister_port(data->port);
>  err_role_put:
>  	usb_role_switch_put(data->role_sw);
>  err_fwnode_put:

[Severity: High]
This problem wasn't introduced by this patch, but should rt1719_remove()
also call typec_unregister_partner(data->partner) before
typec_unregister_port(data->port) [1]?

drivers/usb/typec/rt1719.c:rt1719_remove() {
	struct rt1719_data *data =3D i2c_get_clientdata(i2c);

	typec_unregister_port(data->port);
	usb_role_switch_put(data->role_sw);
}

If the driver is unbound while a partner is attached,
typec_unregister_port() does not unregister child partner devices.  That
leaks data->partner and its parent port reference, and leaves the
partner's identity pointer dangling into the devm-allocated
data->partner_ident after data is freed.

[1] https://sashiko.dev/#/bug/linux-941d9ed6-54ec-4766-95d5-3e81c4e2961f

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130120511.2139=
502-1-congnt264@gmail.com?part=3D1

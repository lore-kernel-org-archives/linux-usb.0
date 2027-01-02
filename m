Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884223;
	b=IuL0OIQs+ktUJXhn9PovIo7D0XMoGuWeRZ5hC6nW0QpBnL58DEtR6P4gVH4pVeu9zv+F
	 58yVpp1KnNt8D9vRx+6Fzd9ROTsYCkuyJ1XfhE0vOdpk42PKJB4prDLkkZJz+T56PBkuR
	 a1dc/sXWrbne17l13m5H8Di5i2GpDXRo4Dfr5SBlHkX2fHCtAcJzA8WIQOWn+ypy0g+zk
	 fXMICRjSVHqnqKGEDCbwnIUKEud4kIZr4+AmFoM5a8xJqRbB6QZhpbylxjh0IIEzHviPL
	 Iateu3Ymf7+cl4CcFFquXK8fkUreJhizMDzu3ZvjVFbFsAsfjEuKZiVstXcr3iRCN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gBQjRLKRGW6Vf8lXaJOoQL/EL4K8dhTDmCvfn+Wtt1A=;
	b=ZXReVq4GmMNzdnMT4lT4ZiusxFEwX8jhV01G8W+U7H7X53fg3nCrw0ks8b2ZIn+/2xJp
	 cFnoSSrammQzXDHozlkytlWK8oCaTwRLh9DcCzqL0XmblaYLhZQaxaQvzjVUNegum+OW9
	 ELvR25CFgygFocMsHiRccNFO/EHFTnKLBS69EPIuinSk9YftxG48RLJ7G+TGdih26yz38
	 mklYsehixWYHEt5xb4tHWe1dTyexiEcHaE1/3ZuOMMauJRljxAu1kmdbC8CdbhfvwHkHF
	 tqDs4pkC/KqufJpoNBwiI4ERGjQWU4OaOl0kD3B2r1zD3QqabVcuktCW8mLzcMWFAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNE0kAob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA12606A31F;
	Sat,  2 Jan 2027 10:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNE0kAob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6B91F000CA;
	Sat,  2 Jan 2027 10:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884223;
	bh=gBQjRLKRGW6Vf8lXaJOoQL/EL4K8dhTDmCvfn+Wtt1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bNE0kAobPPKm9MUqljokQ9z7H29cQKaYrcIeueUUPTDpibhRKFmhQcTf69+GxFMs+
	 yFz3cKxk/NfWGhGiY0NH9vs3XAaxMxRvoIDHRp6XavCxYbN1WuyqjZ8MaWaiYpkJVB
	 eFdXafmBJPxUXWc8d1XJdH6spGUPprUowWA+caywhX8ILw9dX5lBCZ01Y/2tZYTScs
	 ZVQ9oWJdk16p7TK1+56lOGufxCdHumRNfgZ5eW6dlt3lFXUT5gkNU39ytTlpd5X6RT
	 SgO7HPJvn8sHAwnxiHkmiHZGRqaLG0KxFCVlF+jMh/Pam6/0QsiDm8qa7Wq9QDzg2Z
	 LHgm9Wa6V7JRA==
Message-ID: <sashiko-outbox-295298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] pmdomain: zte: Add a zx297520v3 power domain
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-2-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-2-2faf7ef5fd8f@gmail.com>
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
Date: Sat, 02 Jan 2027 10:03:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: zte: UAF on teardown when zx29_pd_remove_domain()
  ignores -EBUSY
--

commit 1543cc53649878f068ed780840a63121d91f487d
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

pmdomain: zte: Add a zx297520v3 power domain driver

This commit adds a generic power domain driver for the ZTE zx297520v3
SoC, exposing the USB power domain via the socsys regmap.

> diff --git a/drivers/pmdomain/zte/zx297520v3-pm-domain.c b/drivers/pmdoma=
in/zte/zx297520v3-pm-domain.c
> new file mode 100644
> index 0000000000000..550cbb9d488f1
> --- /dev/null
> +++ b/drivers/pmdomain/zte/zx297520v3-pm-domain.c
> @@ -0,0 +1,269 @@

[ ... ]

> +static void zx29_pd_remove_domain(void *data)
> +{
> +	struct generic_pm_domain *genpd =3D data;
> +
> +	pm_genpd_remove(genpd);
> +}

[Severity: Medium]
Can this cause a use-after-free of zx29_pd on unbind or module unload?

The driver is tristate, uses module_platform_driver(), and leaves
.suppress_bind_attrs unset, so sysfs unbind or rmmod can run while
consumers remain attached (for example with fw_devlink=3Doff).

When genpd->device_count is non-zero, pm_genpd_remove() returns -EBUSY
and leaves genpd in gpd_list and referenced by dev->pm_domain.  Since
zx29_pd_remove_domain() discards that error, devres frees zx29_pd anyway
and rmmod unmaps zx29_pd_on() and zx29_pd_off().

Later gpd_list traversals or consumer PM callbacks then dereference
freed memory or jump into unloaded module text.  Even when
pm_genpd_remove() succeeds, devres can free zx29_pd while external
references to the embedded genpd->dev are still held.

Setting .suppress_bind_attrs =3D true and using builtin_platform_driver()
would prevent unsafe teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-zx29usb-v3=
-0-2faf7ef5fd8f@gmail.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658728;
	b=o2vzm08+1fGsLZGzAqMPe9K0Uyq+37588ZwQrpPYT65oyhnkEz2UbcNioTCign/kDODR
	 bquZzYFjmrgzoG2eaaVVayzybU4kBnoEb0IP5GM/VH0qqy61B9xT9HZINFI4wVZ1tiZ84
	 6EAZCQGTqzZRURc8+gzgZwdw3+GPyjQXNqrEmJ6/FwkZ40N5J9NRgYYiqXUZ0SHydlRFB
	 PCpMdREH75KXEZ5BApZctLJDoOWrJjxqSKH4EFuUswHUoEWJNa++PKzOuzj0sVqULxT9E
	 1T0Z+RccohqD/p/3Sdkn1SdjZtW00HFUD1um+h+vmqtiXO/fJwAzCw56NLB9dPfmZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TbVaOrNceZCTaAqlfkfe8VmAMPjL1x3URGazSEldj2w=;
	b=rRD+aDqD0xhZCRfSGSQGAPHpN89XYYcPopqnH6ghRXfmmvb93maxIHAHGPSidjbrTOBV
	 Y1xN7SbsF+ACX8osAaUUCXIwXwCpmPq2lGmPwCyQrSZ7taJa88TaiUcotcIaQ71l0zOki
	 fBqAGq/nneS4fbhe2L6XcGbOosR1oe3KRpgX9M2lVCC7xbyC8Sga6a8EFQ4z6Cnc0vIJc
	 Tre+VkMed6atCQhph3+Nt4NiIldP+1p7deiT9HZc7n0ATeUZ/QJ9UMuToMreoH+hqUlPa
	 VUDgMLqkkfFzvWQKTNk3ivd+0MxAIIMTReZFiAdSl2uqKNIfUjJ061MdOi4lw4m1egA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo73JSHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBEB606A333
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo73JSHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E051F000DA;
	Sat, 19 Dec 2026 05:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658728;
	bh=TbVaOrNceZCTaAqlfkfe8VmAMPjL1x3URGazSEldj2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lo73JSHEdW0+d6R54YpYQFIfNg2PkESY8NFIbUiI0SqC7Po8MU8vIOZ48OOM0t4S0
	 OXc4cp0QDwn8F2dIAoqPwn/c5C2m18aO4dptb+749VZwQ3VW7wnRTk/lQKQfqfqE99
	 xYAe/Wfdy97dJuAYz/NsMRggWmLKYyS/y0z2ePVKpwulG/ZW0eIgIMSiBKno1aka+p
	 VefRdB/rAaVtH61nto2KA0p8usNvIv7SDZON3izzxGheTaKE/17B/sY1Yq4UZ7aFei
	 S27IZCp2E41LrLDd1op3MuQy9oalh8HtQeYs4LCfVXxDxrNUoJfYD3qWdCIXYRXij3
	 nezUBEPTMv4QA==
Message-ID: <sashiko-outbox-279051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 05/12] r8152: split r8156_init by
 generation and factor out wait_autoload_done
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218053749.45769-6-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
 <20261218053749.45769-6-nic_swsd@realtek.com>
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
Date: Sat, 19 Dec 2026 05:38:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] r8152: wait_autoload_done() exposes uninit stack read in
  ocp_read_word()
--

commit 0cb8e28f86ba806e2888b729da612dcd184264e0
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: split r8156_init by generation and factor out wait_autoload_done

This commit splits r8156_init() into r8156_init() for RTL8156/RTL8156B and
r8157_init() for RTL8157/RTL8159, and factors the repeated AUTOLOAD_DONE
polling loops into a wait_autoload_done() helper using read_poll_timeout().

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index bca9f607e0f37..aa07659a30544 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -4178,6 +4178,23 @@ static u16 r8153_phy_status(struct r8152 *tp, u16 =
desired)
>  	return data;
>  }
> =20
> +static int wait_autoload_done(struct r8152 *tp)
> +{
> +	u16 ocp_data;
> +	int ret;
> +
> +	ret =3D read_poll_timeout(ocp_read_word, ocp_data,
> +				test_bit(RTL8152_INACCESSIBLE, &tp->flags) ||
> +				(ocp_data & AUTOLOAD_DONE),
> +				20000, 10 * USEC_PER_SEC, false, tp,
> +				MCU_TYPE_PLA, PLA_BOOT_CTRL);
> +
> +	if (ret)
> +		dev_err(&tp->intf->dev, "autoload done timeout\n");
> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : 0;
> +}
> +
>  static void r8153b_ups_en(struct r8152 *tp, bool enable)

[Severity: Medium]
As reported by Jakub Kicinski on v7 [1], can this return uninitialized stack
memory from ocp_read_word()?

read_poll_timeout() calls ocp_read_word() before checking the condition on
entry and after every sleep, unlike the replaced loops.  When
RTL8152_INACCESSIBLE is set (such as on USB disconnect during the sleep),
generic_ocp_read() returns -ENODEV without writing to tmp.

ocp_read_word() ignores that error and returns the uninitialized stack bytes
from tmp.  With CONFIG_KMSAN and default CONFIG_KMSAN_CHECK_PARAM_RETVAL,
returning an uninitialized value triggers a KMSAN uninit-value report before
wait_autoload_done() evaluates its short-circuiting test_bit() check.

On a get_registers() -ENOMEM failure, RTL8152_INACCESSIBLE is not set, so
wait_autoload_done() also branches directly on uninitialized bits in ocp_da=
ta.

Initializing tmp or handling generic_ocp_read() errors in ocp_read_word()
(and its dword/byte siblings) would avoid returning uninitialized stack dat=
a.

[1] https://lore.kernel.org/r/20261021005210.1254886-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218053749.4576=
9-1-nic_swsd@realtek.com?part=3D5

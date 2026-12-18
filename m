Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597944;
	b=HBmt4v9687e4g4IHlHLGBXGOmkZ9Hij7X9mirNV4mOUzrumWMtOL1Vor5E2lMPiVEUuX
	 Ma6h/VRDCVK7np+jcJ0vH+FP9qf4EvQT4Vw7UPk2DnCugGYj3N1Hhqr7rsIdUebQ/vpH4
	 2QdaOfdrvqfLvWk25U9eKuqe50rz4G7Pp/XDfOb1FaYx3kYN3G+ykw5o1mlGZhvhWP8eI
	 YMKO+W9olyb2fufo6Q1ASE6Vpu1jQVJ4/Tokl9pbeQIya9fDD5xeRfJbQ8M6nPATw6ExU
	 JpSzRcVi7bADq3FYDDJ8MlKnEAff5vGEQvj8Yp5tlmzt9+UlK02Rzcme/qAVM+itbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bm5zdWMuIBtYqB04ylc3UWhOBtq7X/ps/WhfvyibEJI=;
	b=gZoMbBy38e4LGWyhk+zqxDrfi4cM/Xw8YPfXK1pd00jhDGYW+b/IeHU3HQ5lhIvLEl/m
	 pHzZqWjHJjrYem1QAHHj3bmFDwJpnm7z6LoD+aPW6dTins8+ENS6pYlhdPoIlrZ+jSJpc
	 60QvH6MNDAiQQKGT+4hzv9BY7HCVcJgrjEW6pvT5fkd8zjbdfLdUPM7p1ccJDrrkFaa9V
	 YmVyIU1kj56qJU2XNAtKyqZCYGfdoxzbl/MM1YaWvQitDo/+FFE8Mttz9XfMBOpmmbeAc
	 hYN2wbUKr12fFHa+rxX9qEQAZQKqawZOigaSd2gSMgHrGxJEdmAdfQ6KM9nw1adXuPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GIj/GE1R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B7A606A683
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIj/GE1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B2E31F000DA;
	Fri, 18 Dec 2026 12:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597943;
	bh=bm5zdWMuIBtYqB04ylc3UWhOBtq7X/ps/WhfvyibEJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GIj/GE1RjQzzMdAsKZ3C1HdTPpbHoR/rNzrLe34WxeiVGD7NxKaofKqeImcSh3Dyz
	 jZDnvN3kTP3J4gWN5Nfe6tu05IkzIJaWg96EGkE3PHxU5J0EgV9kcUHA2UnAVuwfrL
	 8ROINCOdJ8R+lAAwbX9iU7gxpbJ8pQ0TCJ5QFv+NADqLXed+MWne1UUkSueG/+U5k2
	 o5syU0G6M0r5mkH3icNdczdBD5MJiPh0s6fABP3PG0KknUsI6aVfQe8O7b7TxQgUSk
	 yio4c0PXrRA0kByt0ctjG6FBNlxlcsbOtxTTEUnSSm+L2uzsq1bk9URZXX46ZpAqUc
	 JULMZiGmiMRVw==
Message-ID: <sashiko-outbox-277652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: serial: cp210x: add Harley-Davidson Super Tuner
 ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Javier del Campo" <jdcr977@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218124212.3896660-1-jdcr977@gmail.com>
References: <20261215222937.570274-1-jdcr977@gmail.com>
 <20261218124212.3896660-1-jdcr977@gmail.com>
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
Date: Fri, 18 Dec 2026 12:45:42 +0000

> Add the USB ID for the Harley-Davidson Super Tuner, a vehicle
> communications interface (VCI) sold for use with the Screamin' Eagle
> Pro Super Tuner software.
>=20
> The USB vendor ID is registered to Bosch Automotive Service Solutions
> (formerly SPX), who build the interface for Harley-Davidson. The USB-UART
> bridge is a Silicon Labs CP210x programmed with the vendor's ID and has t=
he
> usual interface layout (vendor-specific class, two bulk endpoints):
>=20
>   idVendor           0x125e Silicon Labs
>   idProduct          0x1802 Harley-Davidson Super Tun
>   bcdDevice            1.00
>   iManufacturer         1 Silicon Labs
>   iProduct                2 Harley-Davidson Super Tun
>   iSerial                 3 0001
> [ ... ]
>=20
> Tested on x86 with the Super Tuner: after binding the device to cp210x wi=
th
> new_id, /dev/ttyUSB0 is created and the interface works at 115200 baud.
>=20
> Signed-off-by: Javier del Campo <jdcr977@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218124212.3896=
660-1-jdcr977@gmail.com?part=3D1

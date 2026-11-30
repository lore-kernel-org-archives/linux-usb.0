Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080075;
	b=2zTU+Th1GNeS9hIubAm1lVbeoWwRUOp7e4E2tTJO4n+m3Z7FHcGEWHsFkMWcJGqxmlA2
	 A2r/E7FvtTe3obYRUfjpMfw7tN8iSpm9pdQdIb/dPl6TuIE0wEho8wRD51Z9Ew/VZJOmO
	 jcV4/VPbAkPDj60KXEqcmTDhUOEUrjiy6W8j5BsWA9ZO9x4kvwNa7d3EbZToM+SGSt6Gg
	 OdOVjcc0YnGV1mJIbVW+VGY5EY7cSzjalSlFiDZmTD7OtZhknpiZXAEtfk0MCyHCNa1q9
	 Qoy2macaLiSWv61CQQf21LDatLUjhfWapow3swtkI82oxOGNQ/4IY8rum2HiIYpzIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080075;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=;
	b=w1jCcmZkg1IebTrbjzWyOO+50ebal0wFRCcOPks1xr+YGrg31mp9mNvE93qpvwaX5J8Q
	 PRxPe92eCXEjf+Wn9E8oFqGfU22TT0Bbe14wA3i/sDnqR5zfDUrvzcLQHNU+kcRN8FCrv
	 xfgTvF/c8mfMyOmhj95Ao3a2ifrCzGWxNkTOJTMPg8c3ly2xMICKmEAJfhPKSoDjgkppq
	 1YoHxfxgTR/IkxFP90wTEjzLHHbw4pRnODw+q/KqfKrbYNdXEMwDVWlLK0EThuBVqRtGi
	 P+aiCfp5iH7tw9A6i86WLdWoglxw7aL5Z2CI/snlz07HALiF7Xg8ZTpGghfj52Y+QQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZfvImNRt;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E763A606A31A;
	Mon, 30 Nov 2026 23:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E763A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZfvImNRt
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 405AB4015C;
	Tue,  1 Dec 2026 10:07:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796080069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=;
	b=ZfvImNRtip2nuZWY2PNq6DxrQ9NZVUCipz2XCJF77EyuDwpg6boRGu48z2iB7SJDpi6JwQ
	XHBzsZSx1d7FdNNnAQK3JF2RAJekbVkSzIK74wWCiCW70CMjNdO3LzQ0Uk/pmneuzDPuby
	dT/ADBtxvlWxeXyAfM2m5Y0jye7ifVQMoCZ1Xj5cVhHeRiccJ8dQqNo5fFao1WMf7K6NIq
	ha64JIHUBPGmA2mKHHeoFfrsmMPzniRbLhqnB9yvL2BW153qQHkbF6im0L/WBfvF8u4DZ6
	x5vUHs6mTmsMx+hDNzxaUKPmSsKpGfcWQ3yx6fZZd2w4vQRjOB6cPpLveuDDyw==
Message-ID: <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy:
 Add Allwinner A733
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:07:49 +1100
In-Reply-To: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-2-alastair@d-silva.org>
	 <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


On Mon, 2026-11-30 at 08:24 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.or=
g> wrote:
> > The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addit=
ion
> > to the two PHY reference clocks.
>=20
> My A733 PHY binding v2 [1] already adds this compatible with the D1
> fallback, and Krzysztof acked it. Your patch adds the same compatible
> without the fallback and requires a third clock.
>=20
> On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
> specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
> left enabled by firmware, so this doesn't establish that the clock
> is unnecessary.
>=20
> Is there a manual reference or a test showing that the PHY needs
> this clock explicitly? Could we keep the D1 fallback when combining
> the binding changes, if it's still appropriate?
>=20
> [1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pe=
drosa@gmail.com
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Thanks for pointing out your v2 series. I tested `CLK_BUS_OTG` gating on
an OrangePi 4 Pro via `/dev/mem` (`0x02003304 BIT(8)`):

- With `CLK_BUS_OTG =3D 0`: `phy_ctrl` (`0x04100400`) and `phy_ctl`
  (`0x04100410`) read `0x0` and writes are dropped. `pmu1` (`0x04200800`)
  is unaffected.
- With `CLK_BUS_OTG =3D 1` (even with `RST_BUS_OTG =3D 0`): `phy_ctrl` read=
s
  `0x40000000`, `phy_ctl` reads `0x00034818`, and writes succeed.

I also booted your v2 series on the OrangePi 4 Pro without
`clk_ignore_unused`: `bus-otg` stayed gated off (`enable_cnt =3D 0`) and
the onboard USB 2.0 hub on USB1 enumerated at 480 Mbps.

I will rebase v3 on your v2 binding and keep the `sun20i-d1-usb-phy`
fallback. Since none of the four A733 boards enable USB0, we can leave
`CLK_BUS_OTG` for when PHY0/USB0 is used.

Regards,
Alastair

--=20
Alastair D'Silva

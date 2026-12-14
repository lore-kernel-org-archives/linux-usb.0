Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=kqutTQ1nzZRsWGnyInkFj3J0UF8Lm1ovaptwLToSdPaqIlN+3r5FHAqhu3VLizvOxb5x
	 cq+3iqS/OXdXz3eh3r9bRyioHvv72BFMYBluOlbyQqcPnEYNsFIV1YYiwkRPCi7kH7fYx
	 Rra4trPSNqnOg3JTgjQ9uiKVjq61yGDXNj+OXE2sS78y5Aq7xXimiE1u2kEP2JthhmURL
	 vAhSf9Z2lrjsNzrgizrY+oEMgCjYuZQNDw+fnMigLTsqtJPkt+09i7MFvZDhnfj5H45EX
	 xqDrdNT9tk7fzRT5GT5DY2MN7Mlbv/h5kHtfW4XKI6JJJtAG3UjLXduZtso+4I5AFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=fdP1d+f/w5NFgf3PMgcff5rtvyFf/7T3YgXH+S+mlxH+q3l4dYbAlMX2dx2vmWQOhsyE
	 DZENRbErcdvtfh/tHDY2uRwL7efiIKtMA+uwAzcpO8M0VZdijUSjwv6vKPNWQ3Ky9GOnU
	 BoVL7L4FK/WBm+KOTSNt10QswH/sF/Vzv/pGSn4eyEpsGQcCG48F4lbQZs31xzWQns0Gr
	 7btSpOWZeNjkqIrnk5muLJn3ezb/moDRrbYaiQDA8DSaMYoYql78hKhUVuM3AYozKOF4z
	 9fOX9VtL/apB226Zn3aOw/H2RsGx0PpPzbJIvgmPXAk4Mp313gmJRXpbTZWolnk/+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37D1606A32D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so12164f8f.0
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=kYec7sAye/3RNFv2tohw13h6jUBWM/Kn18Lbj4qmz032dmhIoVVbtOQsBq40dA3jkH
         u+dVqGKYKdXgZraGEeztnJPRd3Zhciv4mTUhCPfTudTZjT0pUk64RrKEtI7ZXRsFYcz4
         CYOCw8OyqQy6pLleB8zz5zrjVXNhAUKtU5ocOPE/yMhDqEyVY+3jJZXDVIUUig8lylYA
         1muGO8fuKeuMaT6dwAPj7zA2ebPO8wlsuKXF31WS3cNs8qGub9/FArwL6xAcfd4TMyGn
         kRetkuyEkaYolG8C8io1wUNxeomOUWsRoXBibeH6CdI1Qo2ncrhR0qtOPOT3+Nv5obIU
         M/yw==
X-Forwarded-Encrypted: i=1; AL+hErF2p0+/7YwnUVJnQo6QsSEeqfJFrSRFmJy3bykxr5vK3xPZ1NQn21XDos2KtpQs9CduO5VUd560i98=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmA+tyizvx6XFZonQ24kFQ+tcpHNz2ULOd1eB9ZSp9kLbheKDz
	4oPE8qwmAw+BL4CT/Dw2Ba2EP22oCmW/p6Hidm11bF/JaShDKbBzdlBkplPYGAvVk2c=
X-Gm-Gg: AZFdTZeRGdW0wkDdiARJ3J1Fsn+MSKascalBsljgX6GEmlbhzJ7fLcn56U4n1cYHELQ
	A0bWrB5Ao4QsJjqZnZMrkSVpw5c5zoqjpebiLIYQ5AZHwIkCSphhF9L+bP3a6Vt2PyXEBpP8ssM
	e5wqWpS0eqBUTiPCoRxYgsvcVoiPbSB4Pi/gr9EnRN8iDktWK0eFc8fl1i015nskMsecX+Uj0Eq
	pw58GCYQGuQQ/OXJBV5YQLJOaxTsRp1cRt6vMtlMo5D219J+3tLZ/5JWwxP1s4z9qR2ieh4XBl9
	nd+eEQa+rPHUKFYe1eDyMjHRFVMX7UAu2cHPC+6gOGEwMXAwFx5au6xNUxnJ71vhRIfXpLLMJ9X
	4U4Y4hbCsR98KJV5QcpuATkO0GKq16/BRGS1v9bUCbACB/b8BQ+FT1/WNhIEhUnnE5QxiF7uMsi
	kSfqu+Phbhxg2j9QGM278467IFJIWhIKR8nQos2ZnOweAslBvVW2ainmcxpbGjpiyjryOHvyl+4
	2EpfvFVzIb1YaPp4z1EyHzDHzTm49GiXtWvn/c6or7NdEIvyfHLvq+ebpsBsX6pZ343rtxhbgin
	afaafxzmf9nGsUhytLcuepG7WenXSkbrqFsfUZj+u+MYS6NA9JkT8NQ=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--

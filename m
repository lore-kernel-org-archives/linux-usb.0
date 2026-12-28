Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416126;
	b=tuLhCDnGfHOQO5ySLildreSkDN9zf9n4wShxbQW97+LlkfaPwHsSS+XQdV9fNsS7p2V0
	 aizbS+UpFLCBWSazq2+LVLczq9EjO6fw2ZrkUGzDQZDQbLMWAsw6wIbooJZ42imkekKzt
	 /SxaQJhwzkiEq3saRb5YX5WesuCLIdPZAxB4N1APCPzMhN+86i8dh+l5PUKfkt5dQwAjL
	 AvH2BHeaU54yp7musJrFQHT02hMATezfZe+vibNHX08X3ldZz18BTemYcRn3kJ4R7XQOZ
	 hGxCNDfNkyF6bK4kQSR1qou8Ljx5R1TQehH+18L/OACwBd+M8JC8NB83maPu3GKy4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
	b=dfehJjSLZqYiRYp7K58ETPXXCVwfugW/4pMvy4n8hZyk4dO5ZIOuF95A0XJycXn0ta0X
	 jeZVjkDPD7c/20oiMwzfECZcpK/wDmLLxMkExiib5PtTBvDB/rJ8u10Jpp3oXajFmrWRz
	 ePFpY40HXJIQTak3H0OKdl7S2lDdJEoEi6ppQ0qYCCTtbo5D+erDDp/3mO+hxM63cUvjv
	 9XtoyFWF8+19ySqpjY81oUYJMPdc1EqecRwLA8pvIaABuv76KR3n4ODqmyIQ0GVSoSBCM
	 lq1z2TfDDSxnAB/cz2iQ48+XfdGnu4WBdDOtX14TKwlIJpT6QKh5jvN5FjDNS8gCbBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CF0606A32A
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CF0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so11463095e9.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416124; x=1799020924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=MT767+PPVYDfaR5oQyRXHpovKv8BQHJTSVF7fMjxsRltloccmsaU9fsrzPnoHlfldg
         rg5X0ejuMqePDLAl4WN1IwL+x7bHanF9sC1NOwOfGeXH0PBAkXABXiP3qigmrob4VQKM
         LaLUMek1kuUZH+EFt86Sl0IZdbkMGl5MY/d48BBuKEWLJEo8mh2Y4ak/cqKJ8IO7KTeG
         JUtlunQ09ectE13l2ev3cGydmdcHc4iQY1KrzvBc6DPpjJ58t2x3lFtIXGMZJrfiIimA
         Kh7lzCtmsxrCKDpAOEBByWCCdBGjO6b3zqiMOFHwHuTYiuKmZjFxX42OLskyjnjrCtFE
         M4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416124; x=1799020924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=1zowGAByvXSIYQowD3GJC6HaGv7HtkX+11FuEdgXIDHXCXEeq5WYPPiUgQvwROV2G5
         CtiGSkt6BVAAOIDdREH0GpKhdAYq/NUjOYw+Go6P8NG3VpzMO+Ku3ELofwouSrRCfyAP
         0H52N32uOWreYhNcp5G19RsB3o0RA/fshbhoCLlAoWY83PgGrzbGzyZSgoYbM/YmZYj7
         3w/n7yxuM7ZRn7XC+Uz8btvy2x0kSH2E0mhOoQTbPLVi+/aj7AJ/s2lP24cSB7EU3ubX
         T3QxLQne8cZhw/CHYCoiamoqELgXO1GT8b3+mulR4OqBdcGoo5iYukFyLl58X8P82zq2
         MtiA==
X-Forwarded-Encrypted: i=1; AL+hErG7Ctr89P6oIWQ5fqUFkZ+go/g3GJPIrRkK47DLOGI18CUwOGzRB0DZRbbqUzqYz8rnnQ3Mh9xwAgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHebMjpAtabdBZB4F/+vyU1CTiIXvBxdAnciltNqQSkvmiG2ML4
	+uvJzkNOfu15lkrXoq3Icm51wa+briRnXDynfV5Y5NG/3nnortVenyYS
X-Gm-Gg: AZFdTZeRfCrQFjD8mJnbazGsTgnRB6U7gtnsodZetSNEMblPzH4hYV/GI3AkuG0MZQ5
	6e0Nguh6c175tntvka+rTuzmpj1UpZ1Qz0A9R1E99Qb32hCcs3O251ZeXaZn+u0jf5AhzQlmjIs
	yhhYi2TO6BjWF+UZaiITeUkOIH8zp6rfQG6Hw6u/wQFASlkrWGqG5PhI8J+BkG/4azpdNMSfTKE
	FgixxYur/r3Hza7/9laJWLWWPU88Xr/S6w5k2dJjK70UG5hU6jDN/9UaYxoqzvAT14XKS/NSiFj
	d6yyZDKxUGFjh0pzFTlFf2LFdar7Hx2yINPboRm+2yUBn+6cmjeBzxWkaFddAopvxnihTr4HfG1
	yeCcI7CuSwUV4xbCZfOA3UL36YGb934VzDgO4HFcDwKhU3HcboOCJEJzG0lOSdOIaTmVKam7HCe
	IwfSsPq1/6QmtKqH1DbLjm4PvOMc7G8Cs/kAfQUco9gsBLVOZ3/X0NP9wXx4ZFovyK+rOM38BOZ
	RaxUjNXTgmpu3ypH0DcuJ0T6kW5+0HgRIMuqq7VFuCCJqfdD2xCE1OvI6BVXLcndEhItCG9jKzv
	W672Cu+Kbunh5pBxBWTXECtvMG9wTL7lw7OFhpl7/RgHdOB1zhN8DlLT9gXSbMQqZKv6lZzEFKL
	P7aowFjLj0NrjSmEqUF/E1O+BJn9Fzg1V/A==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr303168655e9.17.1798416124147;
        Sun, 27 Dec 2026 16:02:04 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm56396817f8f.44.2026.12.27.16.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:02:03 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: vinicius.eduardo.pedrosa@gmail.com,
	paulojjj@gmail.com,
	arnd@arndb.de,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 28 Dec 2026 02:01:47 +0200
Message-ID: <20261228000147.3435458-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223254.3478569-6-alastair@d-silva.org>
References: <20261220223254.3478569-6-alastair@d-silva.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 09:32:51 +1100, Alastair D'Silva wrote:
> arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host

I tried this series on an Orange Pi 4 Pro (8 GB, Rev B) and USB 2.0 works.

Tested on next-20261218 with, in this order:

  - "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support" v4
  - "phy: sun4i-usb: A733 USB PHY binding and OTG bus clock" v4
  - "Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains"
  - this series

The onboard hub (1a40:0101) comes up at 480 Mbit/s behind ehci1, and so
does a Kingston DataTraveler plugged into it. Six reads of the first
128 MiB, one every five seconds, gave 38.7 to 38.9 MB/s without errors.
The MSI-Lite domain at 4400000 was on while ehci1 was in use, and
nothing was left in devices_deferred.

What I did not test: ohci1 only probed, as I had no low or full speed
device connected. This was one warm boot, with the drivers built in and
regulator_ignore_unused on the command line, so it doesn't show whether
USB survives unused supplies being switched off. ehci0 and ohci0 are not
enabled on this board.

For patches 2 to 5:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

I saw that v5 will go back to the generic compatibles and drop patches 2
and 3. I have not tried that, but I can test v5 on this board.

The test program and this mail were written with the help of Claude Code.

Alexander

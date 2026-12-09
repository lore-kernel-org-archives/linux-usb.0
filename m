Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801064;
	b=ZpPrJXwsfJElYWqCEOocR2PTHQ1lxHWEbcL2Y86wVUOwz3DibWH7vDe5HWCX6l+cl1aB
	 O5RSyqg/0EVOvd6c9glU0ARfhz6h62wDhskImvelPk76aZdh/Lx3Qa5Y72FLf55A5u1dE
	 E5AgW6Fu2EsvK535ujV0sQa+/raLgz31bzM+2zpiEDgq8947j7EWiH6g9LwmGaKo1h9Vz
	 26CSTJfZPCSMPRp4D3H9VHGk6O3ntj018IrhBUibUWdgZgbpB4gswC7RQrWj8ePyjbX0S
	 351rZ/362k88wihQNSBv6cfAe4J2Giwd/Ja2GtjpUdfNtZvqT6EpTXX/XhcWLC8BiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bu1K8D3csziGgYHDnR3o5zc1kLYmZ12bC1WgPUoIzg4=;
	b=X7oWfLcLqRvtmPZkZ3p3yihTk9amwPvetLBCvuWQDq8jee3wFFiLLVNi4Hn8RFTthys/
	 1dP2nH4EUO4jMcyZkPVTaoJefEeia4Jz+8Ng+uYZnnHe6WrXF4wZShVg7LXypqp+ya21x
	 WeKmeQqShqgELIwiDajzS4roikwOf9dtGNEdRd9GGW4AuKPqBZLn2rz0ffPvghfPejGgJ
	 iL7QOT4cleBTAadVOCEE+lH1ZfpD9LmAHrMABGVIfTy0fM9t8vmsDLm9uCsuosXUsRv6f
	 BG87QrDZJAy4552u/7XxUxrnUSwTpeMxD80PFVJHIteIffd7ZkC0oBNZdrzz3RiMd2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0wYTE5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EDC606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0wYTE5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F011F0092B;
	Wed,  9 Dec 2026 07:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801064;
	bh=Bu1K8D3csziGgYHDnR3o5zc1kLYmZ12bC1WgPUoIzg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I0wYTE5hBXbYUIWyoqwCXP+RisyyW+UOpWtBis825qcIqhcoHtv5dq2/78L2lD31C
	 91idehyzBz42Ax2KFbYJVRxpuNtm7rtCmLi9/ATSFr5dYZvYJ5fkcpi6u47X9wcfdZ
	 QdG7+p4+tjhtzGt8vC44dzB9Q+fjcoEWLITY784Lf8KLatCOu3JD0zdk2kamCbF3wX
	 aE6K36Fm0z/HAshHW0mldYRXnxtbJqwbZDWCRTpE1cONBXGguFVhtkagm8OgPuwjq6
	 Gnj09eBdPdL4xOkGQ0CAMiHYtkoDjYOV7roV3zdTG4O3rmwplbzS/9eI3DWwXO8pWs
	 CXZjccAXVMK/A==
Message-ID: <sashiko-outbox-258222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v11 05/12] r8152: split r8156_init by
 generation and factor out wait_autoload_done
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208072343.2411-6-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
 <20261208072343.2411-6-nic_swsd@realtek.com>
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
Date: Wed, 09 Dec 2026 07:24:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] r8152: wait_autoload_done() exposes uninit stack return in
  ocp_read_word()
--

commit c4aa0b7ca722fcd227855d337ed2b1ad9113ab47
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: split r8156_init by generation and factor out wait_autoload_done

This commit splits r8156_init() into r8156_init() and r8157_init() by chip
generation and factors the repeated AUTOLOAD_DONE polling loops into
wait_autoload_done() using read_poll_timeout().

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index e58b010c734ad..a1e7a33b2f50e 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -4177,6 +4177,23 @@ static u16 r8153_phy_status(struct r8152 *tp, u16 =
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

[Severity: Medium]
As reported by Jakub Kicinski on v7 [1], can wait_autoload_done() still
cause ocp_read_word() to return uninitialized stack data?

read_poll_timeout() calls ocp_read_word() before checking the condition on
entry and after each sleep.  In r8153b_ups_en(), a failed USB_MISC_0 read
sets RTL8152_INACCESSIBLE and returns 0xffff so PCUT_STATUS matches,
entering wait_autoload_done() with the flag already set.

When RTL8152_INACCESSIBLE is set, generic_ocp_read() returns -ENODEV
without writing tmp, and ocp_read_word() returns the uninitialized value.
With CONFIG_KMSAN=3Dy, default CONFIG_KMSAN_CHECK_PARAM_RETVAL checks the
return value before test_bit() short-circuits, firing a KMSAN uninit bug.

Initializing tmp in ocp_read_word() or checking RTL8152_INACCESSIBLE before
calling ocp_read_word() would avoid this.

[1] https://lore.kernel.org/r/20261021005210.1254886-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072343.2411=
-1-nic_swsd@realtek.com?part=3D5

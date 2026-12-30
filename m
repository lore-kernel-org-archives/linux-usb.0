Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627687;
	b=WMmhleEub03l+0r4byE2lF3nmHrhh03lPzgHpjfn8Qzpws9/niWvvxnRR2zU2eeNzR2H
	 +RY/c+gid9DARRPZYvUXW/JZV7mPbYzk5jnNhQt3Sw9nsB/eI7gASUcqdhlUi1jV1Chv7
	 4LdWFWQp4qazxzO1oO1N0CqTvCc6w4KRqZemh7Pnvy2r6iOeNkXp+2jgNXhvDLDXXFuOw
	 vd/S9hQuPYi63jL/DGWRMYzePz1lT1lSlgEzw0SPTixKu1J4b3imgjm7JTN8qntdvStpj
	 niWxpEUbhE5S2zUlc1LhkxkHNkcx0iGahQjXDxOL+NuEiNTsJnw8RAsTWSKDaEVFciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627687;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XEICm4q8PuQhfqrsH40viHv5M4Gdy91gAc5fBrgo9VY=;
	b=burIN9JJjpPgIl3VMCleOtj4adAChK+nZASfJHvvYhtqZPxRFcEnWM5wYKPiutojXpMk
	 wbk1prN+ecrcaGZYa0uVx8houqTivzKqwS6cvV2XKXD4O74UpuvWkSbuEC2/kwmToNPNZ
	 8OVJY+K/d22yogyE7bA1hHmvxU81VhXqbLWXMIGUKGsbcLZtpve61aAHKyOzyVbXgsqrx
	 ZZsCO2FAwuMHkrKlp9BUyZ9HJqUX5jGpEYQbMDzUnunRC4LQjJN/YD9w4k6qyASgvm82J
	 N3sJ1CaeqkjyHx6xho5FRTTuTKWuWTxMzXYD9YMRj8No48JszJPkY5iO9lPWBqmKyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzGodPcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C71F606A683;
	Wed, 30 Dec 2026 10:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzGodPcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4571F000DB;
	Wed, 30 Dec 2026 10:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627686;
	bh=XEICm4q8PuQhfqrsH40viHv5M4Gdy91gAc5fBrgo9VY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kzGodPcbw9RTN/OWRQt7qKsiIPOzqPq+ntq+BRi693LKoCIIKP4JgIxogxTCE9NOI
	 fvm9Ywpczy7k+VDqJ0Bq0CeE8O4mfDBctEseHQnkdNdLpdZlFO5sQe4EhKOk0fmars
	 CmEfWy3y7MftxjBOQyrM7F9IdddOuPeH3NteABDFxk8tg6vSIUEIzAseIWmeut3Oh5
	 6U+pg9iNPdsto0Rnkdgm0xoJ+YuVAC+NlWT7eGCwayWtehHGgr9Vb4+jIKsLu8x3Tz
	 EvkDxcATMP3gyc/r/kIIO5yjX2uDrLL6cLWqqBMLsziVavsQdJl3/knUGM5ER1s8UZ
	 RVkEkjVvywOGw==
Date: Wed, 30 Dec 2026 11:48:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 2/2] usb: misc: onboard_usb_dev: enable the USB4604 core
 regulator supply
Message-ID: <20261230-tangible-valiant-polecat-9a9d7c@quoll>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
 <20261229-usb4604-core-supply-v1-2-ac5baae11e54@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-usb4604-core-supply-v1-2-ac5baae11e54@oss.qualcomm.com>


On Tue, 29 Dec 2026 20:51:01 +0200, Dmitry Baryshkov wrote:
> The USB4604 core regulator input (VDDCOREREG) can be fed from a rail
> separate from the main supply of the hub, but the driver only enables
> the vdd supply, so such a rail is never turned on by the driver.
> 
> Request and enable the vddcorereg supply too.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/usb/misc/onboard_usb_dev.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





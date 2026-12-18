Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589567;
	b=pvvjiv/GZRaJiMPMiJjeBw895MhIzaFzMKZvXudEWNaEnIZbnhlzxt226rXS+1i7MNv2
	 pWY6R50Njx2jKEsdJdj7xS26t+htvXecrBEi65dRGv6HhVM4FI6GPIrxk+ht4S3QFMH+V
	 4DU639Y2Ij02Kjk4sQs6LXMonZhGm76HKaUOKlEM1IPSWk92qsqX14PDf6TOWDhaMVfgd
	 mVqVFPWxr2UIIC9M7S24bELFnVM13hAg7OEwBvbbvh0ljj3UCpFFy6cHKHMhgFTAtM0jP
	 Gd8BbPvjWUjnIoTw/5SHAzqMt6tGWG7QP3+FlrjaD80sPpec2OhnPlWb7vKaPTmFEKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GYqHq0jtFjsFGwY3dJYIeEG6o5ShNWJAR6C9GzKRsIg=;
	b=TOXYb3T9acNHhNfKCdeytmpJS4DrSKgzQaqK/+T/s5dLScwCFNnPdaqN/1FVp5B0icAL
	 pdqFpm4KnGa+JaXu2QtWJu6syTAbPVfox8qpZeV7t+kZl3ABy3T5/4CzV/n1etBipspPP
	 UAUPQcNFTjL6Q1+IXq1bmoQ5v++JC4Rl1wrK/EJYSmUVY/N7jQ6DJAdRZMcwCH0vEEgZ3
	 rEo/csMx46SO/EwzXWAy3hlk8SXdUHzFgagG7A9TcmyFz354pWlSWs0O7UkOEUsuvMBHa
	 xbbpuW9CYYsJZVQ2KPMS+aztokxBJsKy8o8TSYKPmyF44ZtDXUUAs3zDp9gHsoNvjtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPcio2vb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D356606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPcio2vb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D78B1F000D9;
	Fri, 18 Dec 2026 10:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589566;
	bh=GYqHq0jtFjsFGwY3dJYIeEG6o5ShNWJAR6C9GzKRsIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EPcio2vba18AcFJikDDLj7HLplmiE3pdLm4hjIE8HfFj4IoTVgtIyhY+DNkpmfPpu
	 88bIzn83lAiPs9XJ2oU5h25GQd5hSih0XdGKZ8YzM6rT0yomWRy1BC1H0ClTpHHhLY
	 5YSYr4QPONZnDfBRe192Bm4e3Ra/0HNSYkF2wXOulTx7dkD04rgd38tyBEVq7qtOqf
	 nXhB+Awsuga/YF0d+05+hQNPxJYaExe3idrNyL4Y1WQJnh/2R2DtiQl8DOKyGN2DjJ
	 5EeFGQP4cjzzP32jUphNkhg+lE173GiVtpD9xsDDan1RGf5/2w+Tx+JWotHCrZ4GZ7
	 LDosDhSm5lrQw==
Message-ID: <sashiko-outbox-277311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] usb: gadget: tegra-xudc: Fixes from sashiko
 review
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
References: <20261218-tegra-usb-v2-0-2621f0151d5d@nvidia.com>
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
Date: Fri, 18 Dec 2026 10:26:05 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tegra-usb-=
v2-0-2621f0151d5d@nvidia.com

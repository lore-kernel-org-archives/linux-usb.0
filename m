Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731179;
	b=hMWxX68Xj+PVC/kJ8wg7oPC4c9+PSh/npqcD4+kXIR32mqe6CZMdGsBIBbJZVFx66DID
	 3PiR2XJ1ppufJBmycSPmFVsBF7nBSO9S7Ob+oLxKyniW8yw6WrXGKkwhjM002h0uTubql
	 bO8VdyLav63KteOWXQXF7jprFOWGg1yL4e3gsk++LInRyNohSu1JcV13hVdWior+OXX0Q
	 DAfXliacrCI6m2zgI7eninkNjmqjbL2H2Ehbn8dxsrORboPXEVsr9hvPOjMK5QG0zyUV4
	 GcNOAUkvsw45KdL8eIWk+wHZpAAdHMBNMUQCPLnO1CqQY6iEGmaIyZBbUMUwzX87bmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YwtIJQDwvcBvR7k/DKz86TE2aZK4/Ae/d1DiZQWltL4=;
	b=r6Ds79R1B2nWpFuvyIDyZlqUSBIv+fB4sQzhRjlleJUSwWipzS08D4vYxdYQ9G3Y2Rkt
	 Lp6bKZYTZ5Pyc7c+MljaUbpvjvgEZJZgBYK3dL+8yc/8B6elLcBA1bWdzaRStOOzMsfsV
	 xEV4A815EkBa10G8wp/G1xKfIbefhkY1nEonAcDzHgbEOax1BynjehagbON2whxIOCR7f
	 uH/Ao6L3yfm1lSHotbFDI1cRtzHA0soqGDgQq7o6UwnAhbLBcNE2E1wArENPbIbp0tDmQ
	 SrPUj0c/zDyGNLVlp3IAZaCrQYOlC/H1gy0oJV40TyvDouX72h7hw6to1tDhxNSrkLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4MxLW1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5202606A688
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4MxLW1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB971F000CA;
	Thu, 31 Dec 2026 15:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731178;
	bh=YwtIJQDwvcBvR7k/DKz86TE2aZK4/Ae/d1DiZQWltL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4MxLW1XfFBRJnIoHYgOnF8Bmh5kVscnVUdiG0/UaVZ+qGrGKQbpvkwuS6FE1ziqm
	 mDGLqrh5uEPyTvVEWtW2kmh39n6h+q+GaB3MpL9Uvqp3C5hsZWDEgvC5KnYhMLYmZ7
	 Fo02mcUcEtqQjTPuxFcN4+DMoRD6nqFB6MPFh7Lp2GcSUOYvXog3nVRrwCxNWIFfbj
	 p8sltYR6aypGBc48vTdL+f4KSX9GwT/7eHMjwai9D+fW007xEThAAUZsA5dIe3DTNC
	 EL4M7a/HDlq0kPut9WIHLbsmb3G5Wv77oGGZ6gcGTdFIvIbRKNonOFh0yjyw3m6aa1
	 0/Khh3l9wXnSQ==
Message-ID: <sashiko-outbox-294070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] ARM: qcom: msm8974: enable HSIC controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:32:58 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3 and 6: no issues found.
- Patch 4 ("phy: qcom-usb-hsic: engage HSIC mode from phy_calibr..."): 2
  potential issues (2 Medium)
- Patch 5 ("ARM: dts: qcom: msm8974: attach the CX power domain..."): 1
  potential issue (1 High)
- Patch 7 ("ARM: dts: qcom: apq8074-dragonboard: enable the HSIC..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4, 5, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-us=
b-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182350;
	b=KeFEBUi3pQgZlWrr2k3ge2PZ4l46n0M7aU1M7J9rj1a7MVghY0tXrR23dVtD6YYBklcf
	 LE1B2YcHzgcViIfY7/+A8rpLOGBq+8F7P/KIsGWthmDmP88kF/G15dsoPbq3P+FVHZXnS
	 T7k5NH1Ivs813bsPBTK0zf8GJbqSeTTRYRTogw3jqFAvtHAf+eQYlhEpOy4iJP98UJLEC
	 AjMxy6t19X3DPArEDTsSKcCa+qVdgBkk5yX3kpsIXZFwnk0cWDdxMEPaOc0AkGIzj1AOt
	 zYrl3TpwZd7nJp6h0qb6uMAy4NnlrTR0nmg96KX7QwigFmLnBInrY0hbYo5UCX+dRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sTC8k093mggND4GcFAUdXRxd7MG+jhMnxmPKZY8kbQM=;
	b=Cj6U2NyiNXVPNVbv8mK9Xtdqx5RMQEbaMzHzpwVw4ldknxtcbaFVoaC8w1gGMRqo6TD1
	 HRWzPbO2DLfiCnygdSZudvbo8lUQ+eXfa5W16m00AYQ/zcVrPbOMq2fKETK9Tz5IFuAk+
	 5ciGa6sc/NTCsbScG6PlhfnZHqkbk0CQgIzm7oq7yOX6qgMbOtuUz5sRnMNRNss/1hpWO
	 VfyKaJp1VNtnXrj3OIXdj6OhaDQGx6S07/BnjAa/R0D7bCvBk/jilgy6D6GEguYiySWZ/
	 K9kyPPTK+H/t8aE8+RBUQ0wUVRYT7yORTu12z7Fh7j+SBIckMb/yNl1cP/t6JiZRJTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBlJ6iQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CFD606A32D;
	Sun, 13 Dec 2026 17:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBlJ6iQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF131F01563;
	Sun, 13 Dec 2026 17:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182350;
	bh=sTC8k093mggND4GcFAUdXRxd7MG+jhMnxmPKZY8kbQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PBlJ6iQWDr+oD/j+hvkaMaAWjP++vWf6ouDZp8RN1E2lJCsp4bREryVJrjbRfMjop
	 /YSQpVv9hXe+4Mqbrbqpy7VsJdUwKaAhg/UOs+/3L6gj/n80q4oh2eCM+uN9GnCeW0
	 0EN6FfQmqdwlokx5kugr8tDGnL6tsPXrrx2fKINp3HLBtsjQSvCM/6gnq34Ktn3yWR
	 +AcZVVv2AIRB59hpN9WFqGbfNFXgra2zR68+dFysoRkX/igdfzpEWC2SWa5SxkA42q
	 iebeKSgf4gF8terN1IpUrUtC3GQFwOmtJV+AJmSza7SODbknLIAMDY0YbUXqLA5qgc
	 ahUViEpweU4iw==
Message-ID: <sashiko-outbox-267056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/12] Add the MediaTek MT6375 subPMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:19:09 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 3, 4, and 11: no issues found.
- Patch 2 ("dt-bindings: power: supply: Add MediaTek MT6375 fuel..."): 6
  potential issues (1 Medium, 5 Low)
- Patch 5 ("mfd: mt6375: Add MediaTek MT6375 SubPMIC"): 1 potential
  issue (1 Low)
- Patch 6 ("iio: adc: Add MediaTek MT6375 ADC"): 4 potential issues (1
  Medium, 3 Low)
- Patch 7 ("power: supply: Add MediaTek MT6375 charger"): 2 potential
  issues (2 Medium)
- Patch 8 ("power: supply: Add MediaTek MT6375 fuel gauge"): 6 potential
  issues (1 High, 3 Medium, 2 Low)
- Patch 9 ("phy: mediatek: xsphy: Add a BC1.2 detection submode"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 10 ("usb: typec: tcpm: Support BC1.2 charger detection"): 7
  potential issues (6 Medium, 1 Low)
- Patch 12 ("usb: typec: tcpci: Add MediaTek MT6375 driver"): 4
  potential issues (1 High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 5-10,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com

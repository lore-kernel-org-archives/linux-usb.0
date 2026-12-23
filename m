Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027469;
	b=rVKJ0c7dTiKpgHVfyXoHoycz0tT2NVvnv6Y4j93nX0xJF075EF/BCGYS62lIMMs34EG3
	 KSjfuvA9l3ep90ueOox4Fa6OQMcQCZyhPNcZCmvPuaSclecvRJRWUbrIYYQ7UH1Kocq5P
	 4C9Q41k5hjB/x0w0TsPgqE5IILl+ZhSnUuBWG60IHGHa76mwwHERCwRGuyjqS+IvNDpnc
	 /LKgHsl/0/mK5E30rlplpMLnOZmMmXXVvPjK3ldcey9fLzbRpCBnm0Jb+Op2cz7I9njQs
	 9bRcd+Xmua9XblOZHC5qxqCm5fEOxuRiS3xtiM3/asccBs+VKzvsuBqYFZ6fi16QhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HYTXtbqpJv5hYck33uKOKGqcLEX4PnrQxgecPfKDuzQ=;
	b=2Udw78e/7JmR4/0DSO+4MmAZM2opDVKU6/4VJbrFI2ixpF2/nid53m7h6kBR2UlnAkPb
	 kbJUR6s1JY5/GwUTHr0KakLhJjNk8K/18jyM/JfYJHR2RiogUORG8sYJTbTfIaFfmPpUu
	 bECihKNKvFZwKEQK34AWgD3QZixAWZL1Sj6gfmHmAIGDOuQjQ+/yL0a8BJ21q+6/JUuze
	 LO81Gfda2uPrItDHTXcLHhs5uu5ChDUb6tV+/avnUdHtraPTQwqMtfojdJl6RtRPBEkzE
	 hi5d4uDylBr/DYl2WfDYMi1BuxcEjrp/fBj0ba8qsatu5x/EjrVPutSCqjBTP+XnZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGtg5zRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E65606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGtg5zRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3131B1F000DA;
	Wed, 23 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027469;
	bh=HYTXtbqpJv5hYck33uKOKGqcLEX4PnrQxgecPfKDuzQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGtg5zRyyRx9NWJD3vmtaK9KCFt26DtyoiDv/I/4v5+ecvW63MqpozNdozlu0wj9w
	 V8saCfTM9h+U8LxqGhUKzlKac6l2/xghie2oFAgsVC7W1HkwRwAwCTvE7ndknZjmET
	 vmCzDrIQqkhs+DtLWN64TL9cCuSOdnUVzuKbh9tVMTAiKZBlSUfTIBm2fwQ7uvEYvQ
	 0+f8IywOWSK1gG5vTnagZc0dlvESOVow9ZIQH4dHAzx0bDc0binTaIj9Fv15ezgTVu
	 U/472ElUD4s7F1LcdPhgIztlaSIp84bL8kUZmSDSigH7ajx6rLeqUwg9voblXeEEDS
	 vL2o92Rs/uPKA==
Message-ID: <sashiko-outbox-286048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] soc: qcom: pmic_glink: Deliver notifications
 from a freezable workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:04:28 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("usb: typec: ucsi: Clear the connector state on unreg..."): 1
  potential issue (1 Low)
- Patch 2 ("usb: typec: ucsi: Disable notifications after unregi..."): 1
  potential issue (1 Medium)
- Patch 6 ("usb: typec: ucsi: glink: Wake up the system on conne..."): 3
  potential issues (3 Medium)
- Patch 7 ("power: supply: qcom_battmgr: Allow charger changes t..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 6,
and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025833.gi=
t.tvlad744@gmail.com

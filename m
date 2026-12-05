Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435401;
	b=f2xlAtlNMhLOHteerMk+vXlhlu+HH20rT186XTTSqZDujrOQJIakZdEZoFUH0o3RS7ZK
	 DAw4hQ0sxlgFw7eQTdNxlZB53MNAjOwcJNhCqZmttmrZVOsp8CFuJ1wSjvuviuF77/Y7+
	 xyPhYOYxusYseSljo/hqMkkUAy1O47/tBksaRQZHRN03DGPmjTg/pKKYf7e2HI93A2ibt
	 O78OGWfSvG7J5YOkL2Vjt5AloSPJx6MYoLowbtnf48xFyi45FTVBlh0tUhKSZxaUKydpj
	 e1FhzTcTQ3Kn4OxCMAgL6QKTxoTLcy+Hc3ElKv/qBD4aIIxQsTI9UlCZPhEaXNIKsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hLQA4i70aJvJHdLUuvniuQr2uiO6lGcHvth2UyFrG78=;
	b=w4f3rHEBlYd86Cm8fT8m1SNR9KiybBuzwUCQ6TiQz4j0RqckKphhXjxFJ/3UlnjXyNVo
	 UQWpFAzkWSPeIjlQsIzCf6U06Q3h/ktmOw5rxYB+HIcninIq7su0hHRQnG50V88UYpdIv
	 e7mmbsj/OacS69hEu68m6iEMmigahQcHcwwz84PbgZiU7EcjIsx+a59y2qYWIuOwhLj5J
	 JxKr1g5aX20Sx4mh7RJ4l8vYGpO+dPPXhIkht6xkv4+QsASEeEmPRYvhA9oNzUE3+gm0o
	 Kmcipaumj6P5++0HQsAGToB4ds3g/jLREXLr9GynoputF10AFcwJKrwNXCgHcFUl8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV5TCmCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EAA606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 01:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV5TCmCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B93B1F00936;
	Sat,  5 Dec 2026 01:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435401;
	bh=hLQA4i70aJvJHdLUuvniuQr2uiO6lGcHvth2UyFrG78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XV5TCmCNVFYUeNy986SUai1eBgtxJCmx/L8MF5kDhpy2GKQDKkpdcOIDK3C97IqKu
	 ZN8VUn3QgAicO1NK0G1TO4Zm3tZZCCXV/kd2V9lCbGpli0q+5SY4qRfQdy0+uS1KL8
	 t77ceWPgBbu1P1cW3SEihXkpw3PzV/9pFmWqn5FDz9EybuAyfQwjbfOIM2i0UhAMyW
	 WPp8gb2ClOuLPb0F6aem6/p4bWnBtxJdoT7W2oeKte2/agbAURBXNJz2tdnZIz1tkk
	 dXd7vaulJCXlfWi9G09+hrfns1DMNFVc2sXpZ0EyRaYqkVk203gF3T8cebklTGH5sO
	 YHefsl1aoq79Q==
Message-ID: <sashiko-outbox-250914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] usb: typec: ucsi: gaokun: Validate and defer
 port updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Youngjoon" <getfeus@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261205002923.1370-1-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:49:59 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205002923.1370=
-1-getfeus@gmail.com

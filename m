Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040683;
	b=03HDmDz74mvVHtFti4647fZHzqM/NwCjG8ls9IofkOkLMKA518FZ8ETvX95t/qvN49Le
	 cpP7/iA+C6kwRswXUQq7FEDlBiL6rsrruOFGvlrqbay0wfevFV7tBqAjQNyMYCwN0/6Ut
	 xXKHDrBW4zSZYqaZwkk+lxQGj/TnnwXpUYJs3njy0TKz7GHWNTkLKbqzj09+evhLyJUtS
	 VP3V37cholgJXsNRsIiwU8c406vMFvt5SpHLOGAaTxtZNCzE7kMhR9NBWHavxNEqElnnD
	 A8N7768suQICe5hIRAhMnuBr6wz2MwPsKHQLhqT6w/qSlgETpJMfGMO8mIB62XIW1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=O0d7rclGZXRLO+Rp/kuBqaCtBIvgFzhuh/EfMDbPM1U=;
	b=nKAUbgHt/IwNgRWzyH2Wzw9lu51t04HIgyyD8l7b97vwXA98DbTNnVKaDcvIFeuqYlUm
	 Yh/AiMkESoqX3pFLpW6YnRRcMKREnbAK67exOhHnMKDqo232XZ7uR5ZYaPEiqWl3/WXcp
	 NeJ7FGy+F+YMM1hjJKORUOEIa8cyL9aSbQVbTQhPBxsj//uDa8FnR852tx+tTwCw3+VZO
	 MMtg5yfbmVEevvMj8U3IZus2buKX+3LkPaVltXVMXNDaHu+lr7QzMTynSBTt1T9/f7M9u
	 xXVFxqv7/1iJl3Lp4Tpu2sWHqWnDlc1AiXhwVlmRBNgVFzcGrWN+XV7xcVxsYMhwzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxXGPXE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C324606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxXGPXE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497D91F000C1;
	Mon, 30 Nov 2026 12:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040683;
	bh=O0d7rclGZXRLO+Rp/kuBqaCtBIvgFzhuh/EfMDbPM1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxXGPXE2EWyX190o1vJQHwQ4L+87BDsltFHTlKX1hYgM/HwTMT8inK0Czd7pGWUhc
	 9ZChwExuLKQ8AXgEE7azY5zymXHlpIaMniKucl3tp69TnG6TVlPJcj6aMc0YszHTy7
	 wbz+HZfTsvBPGKkrXENtCZCJw95XgNoZU4npb8adj9XB0Qc1OFuKb8DTVaa4S3rtiA
	 OcnZOq+HeJqFKI2zrNc5hDFo+aGmYacFaNEQ83q5RKngxKjwgQCiXd9ruH8sK5qVXD
	 NgXZv5/uRnpoWI6YCPNg5ADQ6g1HFzVJfz4NqqSpzFExTitHvbMLmQGK16pgdZ3Gji
	 999gSRok3pmSQ==
Message-ID: <sashiko-outbox-241031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: rt1719: unregister the partner on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130120521.2140921-1-congnt264@gmail.com>
References: <20261130120521.2140921-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:11:22 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> typec_unregister_port() does not unregister a partner registered by the
> driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
> live after remove() returns, and its handler can register a new partner
> on the unregistered port.
>=20
> Disable the IRQ and unregister the partner in remove().
>=20
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130120521.2140=
921-1-congnt264@gmail.com?part=3D1

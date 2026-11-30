Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054959;
	b=jz8BlDTpmwM+H4z/hPfiyuu2HZ8p6mx0zKRRUr+SMPPdiGf+0FyPypmUHE3Y/oR3BLbk
	 3rjYksIUB7egUzG1mcW3+OUS7TwtMjjNq8j1m7bOUgYago8lNCPLvh38gVMymGPGeK3AA
	 XR3twk4Q2ZXDNRo1D/d+3a/wdVEGHWkZh0Y/9rSJLhjt6R/yh7Ifxl2/MHCYULel8kOJh
	 5MCRVRLX4ccAbVa3YRllrfw+pA++mupXA9cUxJPQAJWW9OXPTbtXosu7mxrrWDEzxsMDi
	 kYMkZ7QZq3O9gA1LDen7miE5aQL9Ysfd4BOvwZYbucIYWsCMveInCRbnSSwZaK6ezdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zu3/ef8Izyl2rjuXCrxm8Q/kLLg0GyQaJAWnawFKIFk=;
	b=vaht5IubmqmcSzFGF/YDK3X/IMuk8IXHLp4uhYKaJqbfXhikwm0S/Kozsvh3+8FhZk/0
	 G3P3M20eUXvEri1H7+Gzi2bZrBCeFo4/KqztAP+yD8UmDnhur39TKpWT2bq3JjK6MyqQ9
	 dgmhW7+uiLEEWZ9BjMN95JbClTH4ioq7fSo8Rq5YTIWL2QYb0uFs3Nv9HT0B19Xk+UGtC
	 UnVv3HQDCGDumcOdieWVLTB9eI+lodcl5b4wdifU2+robVRopXuj+0mtu5I35Hh1O/hge
	 yrFwP5MIDETNi5xCkK1mKHOKPTkK825Zuw9nnMKFun3XNjP1ktlvaVDhCIqu0L9CEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/MyN6kS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE5606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 16:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/MyN6kS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06A61F00A17;
	Mon, 30 Nov 2026 16:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054958;
	bh=zu3/ef8Izyl2rjuXCrxm8Q/kLLg0GyQaJAWnawFKIFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/MyN6kSqayXI28kreXiCcSk9k/iFB1I01WtwyCfy6AFuJ8Z4kxc4rmwvX7W8ERZd
	 c7XqNXOD4BDVnX3fuXROca9HPTo+rti5YhBJRJe1/qq8Ou7ItTzHJDyrY743u80aEo
	 kUoQZBHnrkxntBRkmWOFsH/7jJrH9sW+U4XV1H9POovNPw35d68yHSMZ12MKFfBR7Y
	 r7iXjpq108iSY+8SE6iF+C9e/q4q0m0UDpD73jrD8a9XQWKFwhl7WMYSGirU0pM+Fk
	 jtG1NL2Un03HXkRBI++yQHOH8cigPr6zv7KiV0c4i7tVGkafJfZb6Qrj0DWvHc4St+
	 nQxR6PMPvu6cA==
Message-ID: <sashiko-outbox-241546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] usb: typec: tcpm/tcpci_maxim: lockdep, wakeup
 and vbus regulator fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:09:18 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-max77759-w=
ait-v3-0-1ee9034dd228@linaro.org

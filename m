Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248735;
	b=xbiC+/maoQGBo3Ic3cWNpxtLsO1/6uRzvRKTGNCu+0rDiK0oHWm5GyEQEKS0U8X8rE0P
	 lSglAFHu9pvNUwfwExUH0hrwi37sVLOcSR5nIvc4jAhTSfomRK0VmFUxrxV1aYZ8rQw0X
	 I/zH0Kd960ujft5CnmOCQ/6YilzZWgF+Bg36K20CGK9PQ8I8UeaQJfgeriTG18xCxOdVJ
	 wvXaSwNUO+y9L6DdGMYGVvzPJRyDSVDDeei95HrJxgAXCmnCHIdj/hVKBni2QVf1jbUwy
	 XZ5uOPfKs/5rgThqvtCRqFV/LQPFvAFKcqh3OUb1lC5z7MMLCyf3bqEIVwP6va5raSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UFNb95wS7zJDLEA+SJj0jU5HZc88LkbmkE0pEbsn37Y=;
	b=mNgJtdLj2HGMbo+g+ppp+ur8MiSVq+bc8lVn09sGKXF38+RcfVHSVjdMM9uskYlMVLkK
	 0uMBWbGUUUIkYxdMrD9eFZQCGtVUZ5/icI0rNs15GebDHbHLDhREbvC+UhS1k/21mGMs2
	 ni/9InYTynHtwywmK5L8SmpimF+q32X4PQmCqyZzTh8lrAWzPWR9CpSGxWAwxo7jzzkHP
	 g2wbpS9QCU56Fg9DaeRmv/OmDkbpVlfdvpV9214Elswb/Q6tT0zg/dx9pjLCUMpoLaWkk
	 MslZlTZdhedgL5au/4c8xtuzf7SySunF0JWBUR9SJTxKhSexSfvPkMSgVFFAK22Uhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKKXcuJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC91606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKKXcuJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E201F01564;
	Mon, 14 Dec 2026 11:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248735;
	bh=UFNb95wS7zJDLEA+SJj0jU5HZc88LkbmkE0pEbsn37Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QKKXcuJfuxXAj0PInQS/2fje+PzjyeMCNA2XQkqqME/FQw//n4yHGdX476qQ0Va+5
	 mn5ZZUYQQQcRrvrlzAsQz1LVQxYY4e41QmQK0b4dpabDQ+pRWRRl9HIA3WeMiQJSMj
	 NsIDHdeXeq4rVWB/H0kXKO1FGNk+U8SasNzEonv0X78bwXhHlp2d2KERf8Dx8+9nRf
	 jflrOuCub28xa3h3VOKzcwrCjgiBEedSSl2jQgmOgLYXMQqcEirScbxjiTvM6q0zeX
	 SW3K/iEG/wgmIpnBM4AVRRXQvrMSN2voalPW2Z+T4oUs8ny6hMqkejc1aH6u8VWKyS
	 p1Tk7Klstl3xQ==
Message-ID: <sashiko-outbox-268470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: typec: hd3ss3220: Fix lost attach and detach
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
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
Date: Mon, 14 Dec 2026 11:45:35 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: hd3ss3220: Clear the interrupt status be..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hd3ss3220-=
irq-v1-0-47cf854dcb42@flipper.net

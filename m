Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676799;
	b=ovept+X1iLlc1YsYMSysUS+G9FetdxVAr0prQI+IVmpgh2jszu2PLjTimt/J36BJ3OVX
	 EDXhAx4cZLMYQyWv6kLlX9Xyb6fcDvVaoh0p4mpulrmrkbtRn1BwWwLoLUrKMVRtqCUJ3
	 8alcQgD2LOyZI7y3mQf6Cgl/PVAG65JNykuj0IPQ8LZZGhZ32oEHC/daRyUBADQ6UCLU5
	 g++vy5LXTFeji+6/VKztzs8fsiIcSXm64Dna6hIZhU78Xyo76ADXrkhXyDBUP+cgKaG+N
	 b34aTyAJVa8oDgGvbvE2ZESAn/hi31H61r8StfpupKnnNXOb3vPHEGjf7j3/OeXABhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TzZNSt/DJgTgaaqZdBRoGxixSSvicJZiwhvqVZ8K1sE=;
	b=TSznHpBaCpIW3zuCKMEQxkaZSHzQG0vmvnrom/oROVuUlTG93yV2wlxcTQcVwDdoF1rV
	 sWXAZy0RWYuu+ynmdVQ5Y8cqbZlPByyQ9wllDDj/PDkhIo4bpPRf0KjeLzBXCTHIOzCXz
	 K/iQQd+ZPYddarL02eMrBOtr5tWeb7vcCamj3+lnI5s8/OoTkYrBLITxwG4NiT2Mzn5C+
	 K7FBd03BICACavVMzJuv8DHxNPcElQreEaPtooX9lPDk/AfsZDtxCyp8AHIRoLjCFJ+SF
	 vH+Xh6XQQM8HsVg+IXsZcrkOtEta9zWpFAouHkOd5vu41sgj0TsN2WRfYjqTqINSGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt4jQYgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B4A606A31C
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 20:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt4jQYgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050561F00936;
	Mon,  7 Dec 2026 20:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676799;
	bh=TzZNSt/DJgTgaaqZdBRoGxixSSvicJZiwhvqVZ8K1sE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bt4jQYgOhiJO4Bxr7sEsdSkN2fT4ZuVOsFDw3GVuyIBhGuWqsImykZlnudMbOjG+4
	 QpvpYDi7iWqxs9giK5wfJ58rAMlXQMNy7cW+LsEP0/Le1xEtacKeqDtYMIrBbbWF0E
	 HPwpCw8o4CspPgR0TwXEFZRFRMFWO7KhPVVffczo3bBKchKY2P15BMMBgl/eZi40c5
	 dgHqL7pLW3l1xBCTIDSWVyUY3Wdlpn2phxIvfZ2C8xjH1PAFnNbzzimjr7FcYpJu5n
	 OKvtWcW3klLa0jMvBbTe7FQtOwSoeMYqV8bHSMmBalFAlnqie8mkcH+LnVLDgTPJF8
	 QNXHOF0KR/DGg==
Message-ID: <sashiko-outbox-255074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] USB: serial: ch341: fix character loss at high
 line speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207194052.24897-1-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:53:18 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("USB: serial: unlink read urbs before killing them"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207194052.2489=
7-1-ms1qaz@gmail.com

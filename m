Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963308;
	b=K6VfGTiuIIC7YGKjsMuEhn/gFjbxKHhtJtjVKsSEXtGhxFi23UEZ4XAOKSlKLPTKFZ53
	 031sOvlyfdrm7AfVXFx4o0RmhjeTdNJiOyO0iz+7XBc4KExJjr24RlUIL0ooug3kOp2IM
	 xwY9csZLxMTOVVYCfj6oczt1JSsjfMeoWOqOX7oBADZf24kbXtQ5ixqxiXsBU9pYdbwlk
	 /J9LB7KsnYFaB5d2iXHTE4N0RERshw8cbeRD64oW7n9+uUPKdVz2Ja57xtYKgh8Vwdoxw
	 vXsAuwdTP3aR3+86SWXipoxwLxr9s3Fp3hI/anKyGFYyB4Ez/vGVlnq0VBmMrsfKZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V4Ruebj23IFhVIU8vY/7hNEb04mMesb5h5fgpn4g8fo=;
	b=lzXcKJkLn0rabiQwqDCOluzplRgx5LVmrOAdTNywd5iEG8kKc6yhrVkbC0w8dX3ioZE+
	 3MSDJhjMfjSyriWFdh/xd0czKtP4xOWLQIsgt9U1oqMf45qqnDZPNTV81WDBCKfqKcgue
	 QAGMwqxch9IadI/kg9z5/9IYdl3St6D4W7GoWV91W3tDDMXaI+g9Wv+M3i47fi8O7G5Ow
	 ZSx/wzoz2C5Y2nFJo9Nywx04i5epqpulOafl4jUGPOniRmopfBVY4UAygT9LisIFKl2q/
	 7I2rZu3xA9Qz3HPRWjF/NgRw6JC6WydISi2L2MKNuJnq20z+DxBD4KaGGRefp2sSnig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZZE42Le;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF551606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZZE42Le
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554BF1F000D9;
	Tue, 22 Dec 2026 18:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963308;
	bh=V4Ruebj23IFhVIU8vY/7hNEb04mMesb5h5fgpn4g8fo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZZE42Le2UIvEZvmCmwrjvgpjHvp/N6OkRvZrK9fhMO/STI12BrqtHV5Le/uTNoJX
	 4szyxeAfDUlSNY0sT+UhnL4NZrs6YHABBTyzlIq/xMlmy8TJh/1GQlqbAcIUrAYGSi
	 eoE8TxZDef1RCFik5xCGfS0+bX3o96l5Fg7Ulxsw0haSbwQP86Ec2L9SeUxCW5Tcv2
	 wc7SHIZD1XSP2idNGvOnopNqShs2IyKQ5Mr6ExwojYyKa1Mu0SRZmwhaQKnXPrg52c
	 Wf1YyyY7CL9k1aG9URUyU6pDoFXfVyAQ6JjmfV02/SyzWOGkcNBf9X6sEQS+z+cyaG
	 w0SHk6iiuqHuQ==
Message-ID: <sashiko-outbox-284790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] USB: serial: ch341: fix character loss at high
 line speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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
Date: Tue, 22 Dec 2026 18:15:07 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, 4, and 7: no issues found.
- Patch 2 ("USB: core: add helpers to kill and poison several ur..."): 5
  potential issues (4 Medium, 1 Low)
- Patch 5 ("USB: serial: allow drivers to use more read urbs"): 2
  potential issues (2 Low)
- Patch 6 ("USB: serial: ch341: do not log -EPERM on interrupt u..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 5, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175732.5849=
6-1-ms1qaz@gmail.com

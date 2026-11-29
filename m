Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945365;
	b=gTKUigA4Pe0OeITMhlRuGlHS9oFTnA2EWFJ6XOowRNK89qNiO5PwvjhBHJX0kk2QuKAZ
	 6a6+3RqljmoW20I3eUdK9L69gbL2VxgEMV2NbPyH/KDiVZBne4PiPkE10Q+Yih13KwyyA
	 Eu/Xadd8XQctK8opbLiJqEayBOvK5GtSJFCs7+z/H4NVHyGo0Bv02E/DqM+B3KDLQ+pTx
	 F1yBlcXp1ftl5wBrv1krwJQEjnBPLVzPovWQcrRdEYj8w6JRIUMMjidEjvj4k2UqLrgct
	 u5DwBu7DKctCzDhazQMYXH4HGXtyZ3gY9S4FEpvLyFPN4pRToYBcNa/Kd0eoFWsEvwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945365;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Hg+lUMu2WUm7DFae1wH5LlkKyqltZaHbLQ93RkU3Li4=;
	b=hp6NR04HJhZaWOXetOuHk0/C4vZplWg0ZO2mYp9ZqojwVYpEegg/zEP0GqOEApKtWaGR
	 vb3SNn3jS/JUfveSLhjtBHcAUZe4jQGqk63T9esllXp7ORwWIwrzk1dtol3ZaSHMfSPft
	 8wey4m3mYh1dPKaSw1RPBP8zcbcQp5HB9HsMr2ory/l2HazDhNm+MdyzJ/xQwDcZ5T1Nr
	 Wg/tqkrqKhD/KgzAsmJeRqcTlp97mO7pOUJhBr0ggrcJwk4azYbD9AGPmRgRA/bpqN0tS
	 5K08msLD0rFyHdI3F7iMpdQDDtgLeKcOkQ0Nxlovq3EEWzbjC/bgy5uvxKCNsqacChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQlKwEEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB3606A32F
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQlKwEEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851F31F00897;
	Sun, 29 Nov 2026 09:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945364;
	bh=Hg+lUMu2WUm7DFae1wH5LlkKyqltZaHbLQ93RkU3Li4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eQlKwEEWvwYbhGW/CywXsUOcAlymjzCeK4Bu6QxlpylUbmQFYpgeYgbh/NtmVb/L6
	 QuW1zpNdTihm1zgxbGGfHJ7YGHByItwWi49MOJcNEM4hY/v3qvDLZ5CbD0ygPJMDTE
	 /Gcpkn/bxYanMtlWXkhfumqPyOhcs8CBMmbvGZz+Z53xRvQv3ZYcL3/D50hx/m1Iik
	 mlZXy5ahpu0BFqnPF3490I7lyN7yRZ3APrYiMbee83Mj8PJNtQLDuIL8KQFbdzkRX2
	 XIs6FA0SuyMEuo9nNPY5zI1QF/ZEEyPdjBMlzcD9tsDG/VG77V34AqCyyVZVFN9cub
	 fGk2LoO4vdFMg==
Message-ID: <sashiko-outbox-239472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] Add USB support for the Amlogic T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:42:44 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 2, and 4-9: no issues found.
- Patch 3 ("dt-bindings: usb: add the Amlogic T7 USB controller"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129092810.1460=
43-1-tanure@linux.com

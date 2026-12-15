Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332359;
	b=QizZqiH3DWSDfyJhfb6mW/8A56q2vfhFgfoW6DdLBcpEqX/ZRfajGOkFGKTEgu4Xulmg
	 irJyP2gwMaXoDwxcawkU1cpJbGRCfqaZvQJK9Sp9cU9iDTId0B1JIzXmSjx2zDQwrQ6lz
	 heU0PSANo9q4axAYC5GEQHxV17cXVtONIbtfkHoaTLgOAKiuH+JlCII2wQlGPLKQnjUjT
	 Pk+PZHfmFiCE/6pL+AnH9Ht4TDWFW6ThtUjeFNgkUnXZ3mbEPMtGkmZ+pk4NDtXCyRkuP
	 Ifx6DSnE7lqBu8eFA4+E5kjcdls1axnU4S+Be22872oNukjcEzJEFQAjDGm1tQptpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k2DD7IEfj5MV3Wyp/EHeZvnozJoQvjqhAgqlB/9rHoU=;
	b=oaNQRbKUgX3o9r0w7F9Ka5cS/lYbS3UWVERpHkFaF8l/A9A5T81tXl+rK9t6eV7fgDDG
	 nNXvg/JRxzcjyAvqfAAqd+3CxMS2DhXUcVvvRBKkKVj5I8HpoBl0gSgAMRs+NTGcLahcD
	 J0InY98XpYOgz34nuHZoUsvZWoY10GsFoGUyrpAvOl5R2tOd8+uGAr4CrJduLFshFIKwz
	 CcYRIs0CdGVjNg3+VtYj9WiDkCgsUnRZOuUM+Moyc6R6rGA+RnJXYq7/ColEiauNw3eDf
	 VFWhLIc6bRu56HIWS2h6LCwQCrRVr4+aGZfuHhyQfVE587UK5TdiPFiUmfiAMAZDmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox7s0dFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B99606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox7s0dFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0839A1F00936;
	Tue, 15 Dec 2026 10:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332359;
	bh=k2DD7IEfj5MV3Wyp/EHeZvnozJoQvjqhAgqlB/9rHoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ox7s0dFd/R1bwXXPdB+Qe8aSIpiHQaNYzi1jp1JXGXNnfojJU2Zkk5EMVD9JRs9EY
	 RJPrRUA8XIE6q1Bk0BDwuj4JHWn88I2XRI7yNf91iYtTPHr8oDYcHmkWEIlXLpN/d/
	 sWSz/K0I4ZpBDch4r5u29uEeE7K4gL9fQeXaBz+3wTZIzr603FYQscZo4KNU5mtOk6
	 w6Lm/ohw4yNYGANn7RO8g5nEbL6sh7/xBRnosMComAPBHG+XI8MJQkFrpV8nBAjB2S
	 7EpYiW/tU97+RLfVxoSaOkv+tyi98F/ykeJOE8v+rBA0NaCU74lOufhl4U2dL3xovW
	 VTMeHsK5vw7Ng==
Message-ID: <sashiko-outbox-270440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] thunderbolt: Wait for DPRX before creating the
 next DP tunnel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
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
Date: Tue, 15 Dec 2026 10:59:18 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("thunderbolt: Do not complete DPRX work while the dom..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215103728.2585=
571-1-Basavaraj.Natikar@amd.com

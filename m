Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211783;
	b=3BJmBo12ZMmjR0LnesftNn8/snhUenf7dMnKGVbIWmrjXhU4yY+riOFZFj+vpMeB253D
	 kNSd8RqHuWV7QSdfjbs96v5piK5ee0xG26BYChhscxLob0jSoGjPRPUoJ7l9c3nNiVkeg
	 Mf0FDWXJDrYHz9EtVjI85AtPVYEuJyKNEJ51tm0PYQyEEH/pZAx5fm5mVdkCw1qoPAu8z
	 in7zPdYq0tu/QW1lyy13RxtXIEpFDIk0+ZKXZG5SsUvCauBfeq2WkT670WjbFnwPMhaGi
	 u3rIVPgGvQfjWPVjfzLowXQLnZv9QmFo0pnLX6GckWoTIDNDrJGQrfLJZHupy8i2hfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ylj+/9faPdPygHgfRKz0M6b9bbkh0a+bT8KAdX/tV68=;
	b=m72FvoRxe8YHgoyVBcggHl3DDsQFHW2oaM4JxPpiHV5lPA5OLtf2o8t5XgYrRDzB9LtK
	 rEW1XkzQSTZiJ3aAoyPmSav3zeTJkJJbuOZ4Oss+VfUpOlqtRBf7+yfVQil3BCU2kqYXr
	 yiy+VwTBbgjf4k2YKx2hvRMSpyiROyG58nQpdb4a3NbHwsJHDvAfeRjYxsXYgAA37n6jh
	 Yyazngx7zBsIeF4k7vWUvdZWYwOlCeGV6PpvYoXxuI4kOR5RezBxwGnNfqidH60MHEpt4
	 NxdfEldt83p69ts3w6fcYlYtyp18/TJrBB94YEk4foSY7RfIPZaONjNEcEsYBFSwIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWfCbh8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51F1606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWfCbh8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF02E1F00936;
	Mon, 14 Dec 2026 01:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211782;
	bh=Ylj+/9faPdPygHgfRKz0M6b9bbkh0a+bT8KAdX/tV68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gWfCbh8EuU5j8KdFqrg7DfyeeeySwjpxu8AszCv5X+A/wN4pDFX7osDZfQVcKKN+w
	 YWnrcHvjUd5xk12agjkiSyEd1CSHXI/Ox4bE0Fztrb/qwnM40cjPR8zlbmb+Drsj9P
	 dZIm/JcwtYFw0bDU6WwzcY5fVL23XVeT4ye3Crb2JUGVlvEIEnNklBDi28yyxaM8Px
	 YvhafwIjrkheDVST6angW6BjPE0UVd5xwrqj8cqDOD+i8iMDj6YBPrFUkcMs/yp0dK
	 Wu9FnyL0u4om+5Wex/jRY5S7sqiTVXcRbWIQ3vF/qnDjMyK2y6T2QS7Ich/38jdiCM
	 FFKrnU2G8T4QA==
Message-ID: <sashiko-outbox-267570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] usb: typec: ucsi: gaokun: Report HPD low when
 leaving DP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Youngjoon" <getfeus@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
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
Date: Mon, 14 Dec 2026 01:29:42 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179720998844.513.17=
97595033302301904.gaokun-hpd-v3@gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075692;
	b=CYt82hGzkXfzivbMrk8aRpIU0V3gWGksIajWwkNQ5WLPFmMAK/Tnzg2igrK0ilht8rBz
	 /9AGBH2wsPuWwBqd4hKKpMu+mzrJ3XWKZWrw7c+5Eis7FjOSZnBD/7yqoNcE+xinQSrjM
	 684PXmdXEaYsfzinqvMPB6qHQP1XYvAplA1SxAey9uFPU0AG27sD/zi0YBV4Mjd19xnkd
	 sqjBLVf8wGOm+YY3JVwQEDR2+9yCiAsyqqbS2m6XQMPBWGhUlirf+Q8tYwfC8mVUkGEmv
	 9r1shwYANf/B6ia2yl34rv+rxX0X+dzHZNNvK2/i/FGlBg9Xg+SzRqAm46BMVwD9Alw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CuYjn7sOmj2uzh6U+0ffUP1e5219E25UvZIrjiB8FdI=;
	b=j2nak/3Viv9hknRfVdO3xjQGfoaOOi4MV6grY6QD1EXQdc5sv91Ww5XDo/G6zdOdwBdK
	 qyQ5Nnl0nl0EZG/ZNWUISRxpof4oEWRD+q+U1+dWLy4ruZdHoFpkMTv+R3wsuwy6k+aLW
	 7oH3YKIaNbsawpphtRN6YLgJrrAd7rlvRijpLK/lY/scXrgAY0JSwSjyztBqctq3fUi95
	 gQnFIWnvO283UR9HobaaYmpKRQOgRSk0sBF98BmTuH98T9r0LgPbI5+cTSxlGv87mC8hA
	 ruEt0ULQQOPcGo+W58SVBkxNfJgpFY/TumBD+/ScXNpaUl0XCCdY5vEGoN+s62iElww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/IlXtcr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0940606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/IlXtcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D911F01562;
	Sat, 12 Dec 2026 11:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075691;
	bh=CuYjn7sOmj2uzh6U+0ffUP1e5219E25UvZIrjiB8FdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R/IlXtcrQloikvT0ajdxjBLpo4/ef3byqJytEB48Bt45phuE6i24gs1BlHLYCvDoS
	 TvI6HG7K23F9BMKjbGDcRixEJvZInjYa2NErEHmPUx8zk+NJwouOTOkkgPsQBhYjjl
	 nuiHHhD0ehkmfvL+hrY7831vSrsgAoHIFTec6JeUtkkaXtG0buoaWc4WXPDEcifVAu
	 53S/x5b8BnPK0HOExgOsXFuyDAAPX9WDE1w3JZu5LWm4mGaPIqeKAgJ+G1RQ/4z1Kp
	 79KUZF5lRSMUjiEywAsCFTTBuCifK5+hi6gRjKx69KItY5aiJ2PyqmwN0KozA3qoDI
	 LHnyH8kPvT6Lw==
Message-ID: <sashiko-outbox-265492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] usb: gadget: u_serial: Fix the console request's
 lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
References: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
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
Date: Sat, 12 Dec 2026 11:41:31 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: gadget: u_serial: Free the console request only..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-u-serial-c=
onsole-dequeue-v4-0-c338d10433ad@gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097925;
	b=xg4lPAjZaxzZsYXipVz1pEuO5HgbwQrPHuRY7O6+3odLkWeMafMQ0+JfF7j3wmY8p178
	 OndFl3hC9cF0cWtdExB2wYvFVK5hqNBNQKhQKDlRNv5QyE5ZYOatts4gU8/BzuvSKcSFx
	 54JlVQaGooR9xi9NH8l5KQcE4xUDj+5p4hAv987ObFJgHMf4u8cg9iIBrHeaYikgeWSbW
	 eMUAsBO/Ftwi6qGk7vjXygQ79SVrRRMkd8WbXji8f3MbK/oUlXgTooNq9IkgdFXVBltFi
	 kqjvks0pbP/DOoTZCBHeD4hCVXb2I99nWVmNz38G729Ctg2uqrMU3bH4eyCLZOvyajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ienoO4HFYgDBJttGtTrvnUnyci6irzuYuPQ3fsaWksE=;
	b=P4Xc+xsU5wME2ITdLRQWIBg6qN9875trBG4M5SunPKSTuZvldm48oN6johPD9owhWmy0
	 eTj0D6rDHsewkNSyhzxgqwvZSEEtbjgTDsxXZM8YUHEwhhmuMS1/ZWZn8Jm6nMqxT1t3P
	 OF5MrEt1OfPcfVt4zc3nnkk7ozi2BWxnA9+nRDWay42+O/BuZdyPzoeFl76gabO4FCgVI
	 cmbcE2cNE7bVb+crJ7VShw/nXE4q6INF+mcy6ia52C0EVyqVG/g+YprNHKFqlOcxIuEEE
	 5iyBWXUzKb96fmLwpEO/MeRilbUdlvLvbooWaedoEBVNN/1cRYSikwE+vSHwntow4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5F4P0M+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C374606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5F4P0M+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478CD1F00936;
	Sat, 12 Dec 2026 17:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097925;
	bh=ienoO4HFYgDBJttGtTrvnUnyci6irzuYuPQ3fsaWksE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W5F4P0M+FCJQ19RWQJOrA9jCSCj8isGhDUtXGmghP5DK0muaUoCWRkLBBZMDPoJpu
	 K6wRgY47K/cexWLLuRGTNeSKqJCRVpR/ZJygcMdRTA7zGDap98dPDTXN2PVAj82Qso
	 cB9qa+u5LI1nASweDCXDo0tKBXZEgv1Qx0yqWPrlFjq4I64WHSu2MS/WYgsl/7HZGq
	 fNBv8cGUcEB6/gaEEcsHWkLOhuzxoDBVJ3HkiMIrzMSxzRNnTzq3u0J9sSqiXfN/au
	 p8ONnvTCtqDwIN7x7Bw23XV3r4UTjTox7wTVAqhq6I9+5/OtJztwd70Uqx25TIfJ9x
	 2pjHNxfp7GUjA==
Message-ID: <sashiko-outbox-265848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
In-Reply-To: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 12 Dec 2026 17:52:04 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: dwc3: dwc3-generic-plat: Add Renesas R-Car Gen5..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212174244.1588=
93-1-marek.vasut+renesas@mailbox.org

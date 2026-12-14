Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211274;
	b=XapLKP1AK0dvpR80yxadIYEY4wAf7KGNBGbyh5tPXxGOu2iuN0St/R0We6A7NgzxP97e
	 qTbHzn5f7NZ1CLgFfG6ERZiCOGoKWOhUzoR4U1BZDTXoN60rXqa+pArUpIUqGCIO3vKKm
	 6ZCeKJlfQ+0a4+wdJeo5IABi3pvpDy5wh/1LDYfp2GCDE8nVS3cnUW/0/VV7ONZ1SaYIn
	 FrKPJvNbmfAhAVnJsUp9sFO5Nu63afnJpRSVbr3hsYt3mnRT02dLxCh52AlNZnzjEF7hR
	 09zlJHcdL3MHvlczdwwo2wOw+THKqGUJDgYJQv0QARqGlYiE+1gAGybMjMbHPYqfZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
	b=yX6g4DYc2Bex6WOEf1csgh2B7Doeeyiz+JLKEuKv4w6bmXhy/M/v7/Sen1kOjIUKsjHO
	 4bwHl0RQQYKVy5dO24LySBrANqepifxEKQCHZLFH3rGvBFNeP/CXsWcIXR9jzVCgR5MbA
	 y1DdFOkEISvkHbW4pfpc50uQ/sXCdR5EiOuplrTuAbEO8H/56HcP+wUMJmLzeT7habYhg
	 c1FBQeqqcyXsQDwAvZFMgEtcHI9xJJvc5fSeTBBUh9LChtNV8dYlJ2i3Kokkyp6wWbbz6
	 PDsn84+Vd0dUDJNWvLynSkXvyHqY1fc8ddX+jwadtB6EyIdPj6Xu+ygYukmA8X84gEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPSumNHt;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B78606A680
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B78606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPSumNHt
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1332426a91.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211269; x=1797816069; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
        b=JPSumNHtO65S2foayu/oUL2mXLTZQ3kLnawavYvdLgtd0P6icPNFGoLfVNl+ND4ywc
         Y4E/++gyY4kqkI98D9YUaUqYCM+QLScTViBi4nXm2ZLAZwYAwaBA+DUtaQ7VVngsafU/
         9jEnP1bV9sopfXOeJEtpGJrnjNwnoneKok+dD3cGfgexBYPZtVVSLz7qB3Xk9iD6QFg0
         NZC/1JsTSxGO/ITr4257ilWO+dhMKeBuyApUeUr8tVZ9l0sC5D2S0507TSLAg7YPOujI
         6iUt/shSayhV/tzv6jM5x5/LRGUGTFvsdiY1WuKM/UytzXy5FuiLmwk7jOIn+mwTSB4s
         J3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211269; x=1797816069;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
        b=0nqELScue6plu0FQuWh6dPlruILIbxFeJS8A/uHSSm4v9yrnZgdwpAIbLEEIwuOdzC
         aLexZ/t1VwXpR0AmQNFsWtrXl1h73j7jNBzMPwyM/r1+fjor+6yzP0lXM4nce7LP1O1E
         k3NavFNMlZpOhTvG+QmVMEPhOnZQoGphkNh3b3OQIByeOYfxuNfvazikoaCbs0SLfDSi
         SC7grYtDx+tBTeUZONrk1+P9S/CsXYgvMd3xVDDOazINqgtneb07dsMHPDgqiNIcuCc0
         pdfLNxeSRt0WFK3UP/LbHg+lxIvdBIsjAI2RSsaKc/opDMFQKqrLOdfgpnzuKvQDsKcj
         C9iQ==
X-Gm-Message-State: AB4q+uGy18ome+bXSjiGcuGImGRQUYRx42AM4Dy03mphzyFJ4GAPx0+N
	oks4ewYJ01IPJw1X0kwJd16vzgArTlftAseCHO5ZS7MfcBcHAm7Gg++evyrFcS9Z
X-Gm-Gg: AZFdTZc1jeO7AetxBWJi/Ob5GwyhKoI2YX6TjNPxAn/W4iqg233cWeNC0wb4isuD09T
	iD6O5+8iZbsx/Ub4xN7Ljy8UutnKZ5X/nlX1daAf1KoLdjsYKCbNw//xSt1vwYJaydHPdNswqWW
	7s0H1MAgAF2spwwNshjiRv/cang5ulXo/hq1lfqkYKe5+A3rRBNHY8vcaocW2keqTEm/HndLdVA
	ojfYsMP0Vkg20JLk8N8TSPQBQlcZtpLXyD3yOyLeGyfNK/SW6utQDFScyjMxuthiuiaY1eoDykE
	KlbxyMIRwz0b1KS7KOUL1Srf6CcLM+lp72+B5+fHF+hgsXs/K1ljfExkGEWqVrxjTaPd0gVF8eL
	5U2HecnFkhNSEsbdi0IrPrLN8Jxw0sdeTib4rUBz7Ua50RMvB9jPm/cBoPfdsreDpkwLz3C8Uwz
	p9RvwvvpLQehN62ftm27CNB6OYLO3yu3hYp25ziDizN6KANSCvOJJF7HU6TfhA4DqVbwDc+naVR
	ZVdGCo8P/0SkYgphv/4ztC/X85yDrAaC34Xalv1XiipqwkJQHr3VVFP+uZ+ESXjNhyy0FyUnKKq
	yChnKlegFLQ0bDSRJQGSQADmNc/qPC56odRQPx8+7O4ND5121VzwW+GxLtPSFg5REHUTVs26LZe
	eqlQ5qhEFGL1m0Iln7ciOA/XdHngMlc9xTqM=
X-Received: by 2002:a17:90b:4d02:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b8dcda58a6mr3328541a91.7.1797211268971;
        Sun, 13 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm2060593b3a.37.2026.12.13.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:08 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3 1/2] usb: typec: ucsi: gaokun: Forward HPD low on physical detach
Date: Mon, 14 Dec 2026 09:59:49 +0900
Message-ID: <179720998845.513.5825495359366609789.gaokun-hpd-v3-1@gmail.com>
In-Reply-To: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

VW5wbHVnZ2luZyBhIFVTQi1DIHRvIERpc3BsYXlQb3J0IGNhYmxlIG9uIHRoZSBIdWF3ZWkgTWF0
ZUJvb2sgRSBHbwpjYW4gbGVhdmUgRFJNIHJlcG9ydGluZyBhIGNvbm5lY3RlZCBkaXNwbGF5IHdp
dGggaXRzIG9sZCBFRElEIGV2ZW4KYWZ0ZXIgdGhlIFR5cGUtQyBwYXJ0bmVyIGhhcyBnb25lIGF3
YXkuCgpUaGUgZW1iZWRkZWQgY29udHJvbGxlciBjYW4gcmVwb3J0IG5vIENDIG9yaWVudGF0aW9u
LCBubyBtdXggYW5kIEhQRApsb3cgaW4gYSBzaW5nbGUgdXBkYXRlLiBnYW9rdW5fdWNzaV9wb3J0
X3VwZGF0ZSgpIHRoZW4gY2xlYXJzIHRoZSBTVklECmJlZm9yZSBnYW9rdW5fdWNzaV9oYW5kbGVf
dXNiX21vZGUoKSBjaGVja3MgaXQuIFRoZSBEUC1vbmx5IGNoZWNrCnRoZXJlZm9yZSBkcm9wcyB0
aGUgZGlzY29ubmVjdCBub3RpZmljYXRpb24uCgpSZW1lbWJlciB0aGUgbGFzdCBIUEQgbGV2ZWwg
cmVwb3J0ZWQgdG8gZWFjaCBicmlkZ2UuIElmIGl0IHdhcyBoaWdoLAphbHNvIHJlcG9ydCBsb3cg
d2hlbiB0aGUgc2FtZSBwb3J0IHJlcG9ydHMgYSBwaHlzaWNhbCBkZXRhY2ggd2l0aCBubwpDQyBv
cmllbnRhdGlvbiBhbmQgbm8gbXV4LiBUaGlzIGF2b2lkcyBhIHNlY29uZCBkaXNjb25uZWN0IGlm
IHRoZQpicmlkZ2UgYWxyZWFkeSByZWNlaXZlZCBIUEQgbG93IHdoaWxlIERQIHdhcyBzdGlsbCBz
ZWxlY3RlZC4KCkZpeGVzOiAxYzJiNjZhN2Q3MjUgKCJ1c2I6IHVjc2k6IGh1YXdlaV9nYW9rdW46
IHN1cHBvcnQgbW9kZSBzd2l0Y2hpbmciKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWdu
ZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tCk5vIGNvZGUg
Y2hhbmdlIHNpbmNlIHYyLiBUaGlzIGlzIHRoZSBpbmRlcGVuZGVudGx5IGFwcGxpY2FibGUgZml4
LgoKT24gdGhlIE1hdGVCb29rIEUgR28sIHVucGx1Z2dpbmcgdGhlIFVTQi1DIGVuZCBnYXZlIDAy
IDAwIGluIHRoZQpyaWdodCBwb3J0J3MgMHhkMyBkYXRhLiBXaXRob3V0IHRoZSBmaXgsIERSTSBz
dGlsbCByZXBvcnRlZCBhCmNvbm5lY3RlZCBkaXNwbGF5IHdpdGggYSAyNTYtYnl0ZSBFRElEIGFi
b3V0IDQyIHNlY29uZHMgbGF0ZXIuCldpdGggdGhlIGZpeCwgdGhlIGJyaWRnZSBzYXcgb25lIGxv
dywgdGhlIEVESUQgY2xlYXJlZCBhbmQgdGhlCmxpbmsgY2xvY2sgc3RvcHBlZCBpbiBib3RoIHBs
dWcgb3JpZW50YXRpb25zLiBUaGUgZml4ZWQga2VybmVsCmFsc28gaW5jbHVkZWQgYSBzZXBhcmF0
ZSBvcmllbnRhdGlvbiBjaGFuZ2UuCgpPcGVuQUkgQ29kZXggYXNzaXN0ZWQgd2l0aCBjb2RlLCB0
ZXN0aW5nLCBsb2cgYW5hbHlzaXMgYW5kIHdyaXRpbmcuCgogZHJpdmVycy91c2IvdHlwZWMvdWNz
aS91Y3NpX2h1YXdlaV9nYW9rdW4uYyB8IDEwICsrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA4
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2Iv
dHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYyBiL2RyaXZlcnMvdXNiL3R5cGVjL3Vjc2kv
dWNzaV9odWF3ZWlfZ2Fva3VuLmMKaW5kZXggNmE5ZDUwYzFjMTFmYmIxNmQxZTM2ZjA2M2QyZTU4
NTdmMDQzMTQwZi4uMWZlM2ExOGE1MzExZWFkNzExODUzNTMxYzdkMGEzOGQ1ZWY0YjA3MCAxMDA2
NDQKLS0tIGEvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYworKysg
Yi9kcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jCkBAIC0xMDMsNiAr
MTAzLDcgQEAgc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgewogCXUxNiBzdmlkOwogCXU4IGhwZF9z
dGF0ZTsKIAl1OCBocGRfaXJxOworCWJvb2wgaHBkX2Nvbm5lY3RlZDsKIH07CiAKIHN0cnVjdCBn
YW9rdW5fdWNzaSB7CkBAIC0zMjYsMTIgKzMyNywxNyBAQCBzdGF0aWMgdm9pZCBnYW9rdW5fdWNz
aV9oYW5kbGVfdXNiX21vZGUoc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgKnBvcnQpCiAJaWYgKHJl
dCkKIAkJZGV2X2Vycih1ZWMtPmRldiwgImZhaWxlZCB0byBzZXQgbXV4ICVkXG4iLCByZXQpOwog
Ci0JLyogVUNTSSBjYWxsYmFjayAuY29ubmVjdG9yX3N0YXR1cygpIGhhdmUgc2V0IG9yaWVudGF0
aW9uICovCi0JaWYgKHBvcnQtPmJyaWRnZSAmJiBwb3J0LT5zdmlkID09IFVTQl9UWVBFQ19EUF9T
SUQpCisJLyogQSBwaHlzaWNhbCBkZXRhY2ggY2FuIGNsZWFyIHRoZSBEUCBTVklEIHRvZ2V0aGVy
IHdpdGggSFBELiAqLworCWlmIChwb3J0LT5icmlkZ2UgJiYKKwkgICAgKHBvcnQtPnN2aWQgPT0g
VVNCX1RZUEVDX0RQX1NJRCB8fAorCSAgICAgKHBvcnQtPmhwZF9jb25uZWN0ZWQgJiYgcG9ydC0+
Y2N4ID09IFVTQkNfQ0NYX05PTkUgJiYKKwkgICAgICBwb3J0LT5tdXggPT0gVVNCQ19NVVhfTk9O
RSAmJiAhcG9ydC0+aHBkX3N0YXRlKSkpIHsKKwkJcG9ydC0+aHBkX2Nvbm5lY3RlZCA9IHBvcnQt
PmhwZF9zdGF0ZTsKIAkJZHJtX2F1eF9ocGRfYnJpZGdlX25vdGlmeSgmcG9ydC0+YnJpZGdlLT5k
ZXYsCiAJCQkJCSAgcG9ydC0+aHBkX3N0YXRlID8KIAkJCQkJICBjb25uZWN0b3Jfc3RhdHVzX2Nv
bm5lY3RlZCA6CiAJCQkJCSAgY29ubmVjdG9yX3N0YXR1c19kaXNjb25uZWN0ZWQpOworCX0KIAog
CWdhb2t1bl9lY191Y3NpX3dyaXRlX3Bhbl9hY2sodWVjLT5lYywgQklUKGlkeCkpOwogfQo=

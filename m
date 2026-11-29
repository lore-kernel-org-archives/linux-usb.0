Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972906;
	b=sW0sO5FYaSkGosT0VtEbUZa+BjXYBPAsuEpg2I+6jQyoVLNgDi39Hqx17UB888OOg0+H
	 hZkiJ67wFQ3czcQlYmv/s6ZLjW14MEe5aTMcR/cfwwaxVwDkSMqxRpS1fCnGhRup7vj93
	 uhQ9RItfGzCUcKBGNsFA4rBRr9Kw6DIZpwAwk1F0o8itA2zOtKniOw2efSXCmDKfh8Nwi
	 PJKiU/pDGF+fp9/JX7TgzW1hcNadZ+Okokn+XEWJ8ix95UPOOJfYOWZr8KB+c4arSPRDI
	 6gf1SgOW8xAmO+iBn+zypckzDzp84zYsq/7fh1TF2wZHplGbbzy2ArU5+NYuSxF6xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y/BUy6/NP9VdlGCjR8UrpQG/kBT6QJtIfxGPw8zaAR4=;
	b=uBBCwknx/oLyJzvbPvkqRhcWCa+/6Utmhq8K6er5286/x4HfrPy/g31kQL3HHFOOjSQL
	 oaTw1KZTC7WEjyZONQLlrSyOgz1DFllPAzqSeYfj+VgwWzaod0EwLG7ML7hDDdJMIK/p3
	 5flf9Ue8llU03H6WX8L6X003/3W2utejrNOKK3ckPYRYEYhr87FpxcS4i6e1tvcWK+8LA
	 97+Lb+SSjPYFp0arx2VuU+wmo+A0id9y/Iu6Z9roWB6Dm2t6NjbPY5ICwzfE2zanAY+Xt
	 tdbQJXfD+5hLfc23eYR5mryjWmqixNU7z4D9iF+qZgyMfWu3QVHi1PkV4BhtI/mWFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXKWYInj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78120606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 17:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXKWYInj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBDCF1F00897;
	Sun, 29 Nov 2026 17:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972905;
	bh=y/BUy6/NP9VdlGCjR8UrpQG/kBT6QJtIfxGPw8zaAR4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YXKWYInjXacfbfwfnzhOMp20kaOHAHMM0FeRjv6jbJMsTuZGW7WnlizRNnZR/C2hd
	 j0blxiLlYAcrueGGk60td0THG6B9CyfpB/UjkvIRWR6ZgUcMLLjoahw1KK6TxgVizw
	 QZoamA1nBEbnxeeJbURAakGjZMjMCS58k/qOOf9Jv+fQYwWk2KH7npAA37GJv8DjiD
	 pyhUHIexDzOnfzzOMo7uLfqzJ3Bjx8E1V+odkPS9pNlALqNKHzm6SrPNmnIjMJ6UDB
	 CEBrLdUG3vRsY0z7zLPGyUAw0hKTBTHSBcxjbhzWB4lVfjCFcbcpGfzu9Pav0Se86I
	 8ofdjpB6l5apQ==
Message-ID: <sashiko-outbox-239830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
In-Reply-To: <20261129171800.279922-1-marek.vasut+renesas@mailbox.org>
References: <20261129171800.279922-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 17:21:45 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129171800.2799=
22-1-marek.vasut+renesas@mailbox.org

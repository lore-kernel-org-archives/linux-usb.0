Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866133;
	b=VhAvtb8O4pgldkUp7kSQWV+N5X/DnlzGyWs2dpw/txoK0NT5STrURQviPJxW3D4iH/Y3
	 NtuGDEETFjTeCcV8QzdsPhYxafQoaalTEe3fiAN2uzZVmo8ZopHYyldAdqLa1QedvjeQb
	 k0nB1bM1+NLUMx6qzMWpQ3rjPTzLgYDwbJ1yvfsXHvSupg6envLGOLO8Gby5Qvwe4WbET
	 FFvhSJuKpUhYrEg1dDKzjtc1/BFjObZ9YjdsoJBg+V2ZsY1OZS6cqGNjkc4Bvgn5piVEH
	 7osCh0wVOXy2hxJWZbS311CLd2IBPSSQN3EoJeOmivSuf+PYdRxL4OHvd6AGS9vyX/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
	b=tUyub/5xj9su7Jn2S7Ql6zZGD257HQJmoVT2Mptztg0Jhf32AMiCZyYZw/k3FSPjHpAf
	 TLknbao9M4dusa/50njCDIom/ayVDTB8/+W+3HwxrdsgO5PU9mXo8/PoKtXJgnsTr8pse
	 Ubkq+Xa1XoEQgCGgaPiktzJtEZZ7aNDVGAg0L16wBqBbR0TCmy4gl3yIDIKD/fYJY3jPw
	 OJW1fq0I6u7b35deCukv0/cTrUGIhT5R/xfxdSpW+kGAlFpVgqmNGAh6/HxHjefzRuzI0
	 akTzaQlAY5VBSzteF0HEHYTlY9MWuJz/Wx7DAGOv0JGOlMgZ8mr+O79PpTNzrnvfJtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTs9i8Pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C6606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 01:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTs9i8Pu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1155877f8f.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 17:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866131; cv=none;
        d=google.com; s=arc-20260327;
        b=iVvXSZWP2hDLy8tm73A9NqSiKRPck0ztcXte+nahk9dzulhluvLzvNZODPeIghF6ix
         AuF8VhmooOrt/TJ9WMd+7Je0DUUBjoeIasqIw+AuTAGQT7eqNiccMtnrr7H9BlGRMlM7
         FHn1mkbNyHrt5kgPH7mp5pdGzRvzfIiYqwXrAbHHmxKP4KJ89su/+wSvf6os71OqZWJ3
         GSHsJow2VvIdadG1CjXY3VAZIKGtGtbKkMBO+NZ2rTa/vnbLM0TPAu0LzFwHdMsMsnhm
         pu5PWUHaNUNJqAKc9luxZuHpZD6Nbsda09yoyjegxs7dVH5W960FKAv8v514RafHTxi5
         UnWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        fh=zSVvzuJrCtcuxkoeI5GjUnzGpGSmdFlbzajwhSAla7I=;
        b=Iu1vF9Wjw7SYwXz8RPVJljYq9nB/cxawCwcFeFAKBnZhtt9dp51q9YeIyim6ccS52n
         rs1dwRD9by0HFSwkFzCuFQRZfkDu9xk3YVFGw2tHtrtljcYlGcNEElVZU6La1UuE4Dt4
         gRJCTRyULDDqrJC3prhacUZOC/Zh/aKe6XJQy9JoBXhNIQ2SEmv814zcsO4avzt2NzE/
         u1Yj0LN7J33mhKddjW9QalwRh0Njjv91NHJM9aeOIJUzK7mF1pMKzbGzJvg6H4MyFL9k
         fPAae9M7dBU9meDqnttZVpVOPIL7kAYnZlDfSPk9bcQMpmg78rE3Z5MQwCtZQlv9zfpI
         qAIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866131; x=1797470931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        b=hTs9i8PuN2rHXHdi1VfYPu3VWpAuq45aAYXf814OdO/na5pWO2ees47IxicArw/WFy
         ldekTWiZkgWU7a23BqJOrM6okim4UYzniGzSY+axDEfwCoX1gAHp771agAsEcPun0BSa
         yG2+5mFOINkeeGExt76Hems3MVq4qHMt+7w/ZEMK2NoPzK2nIjyCXuJHU3z6YAmOy36U
         Us8X9zx02mWuBdAeebHeP3eESM8d960xNxTSpaznm7+NwHXPLGaGO+l+tIQPywOKxwcM
         2nZoXXQ96y6L/DdDEhJe8riMzp8Ry6Zxd6fRTyK9L0owY51hu3vl1/eq9xrS56g9CknX
         ni8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866131; x=1797470931;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCocD4Q3teYdZ3ZYUeq1S1c0T9+aePsz9CoRYeyCQ8I=;
        b=fQkxPyTQtAWVYg0tWQHdlFarhy92dm+EXcHiSz8zCbcS29qbAHTqPlkHToDxPGk+xN
         FFvTfuo9yqwakUL/+DlQLYUJuDTtG6hCgpc2Ka+0muwVTY/KqshK1Bo3B0k7K/wqQkh/
         Za9wLR3hLe6VlkAPHUj/zyzFBPVGpNmcj+ETcg3YfxftyGvLsjNTAcqjOUEmsHZjnPI8
         YRcNLoQyhGN/j+5q1Ok1ED7DmqsvvO60n7daxs6h8JTZqpj25rHXqtxKc0ZrjLjmt/41
         FgCuPrhuhsj+G+FWVv/+TKYRgX2YpEbhU/InloKsHhlpXiS2PRjbHuLU0HcAa9HgEIqC
         /Tjw==
X-Forwarded-Encrypted: i=1; AL+hErFZgkiF4bob7vg60O/RfK3FxNQcyGPcahzXThSgsfx5KN/BNngE4QFLjDvfnfb1cDtMz/rZh6I5ASA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh3UCXUrXe8hX/jitx7wLRvFI8y+nvVtol9K8NnWlazMAwd/Sc
	1bGOhiElH6+/2y/886/I3ihRidSdBpw+opwCk0iVlNgUtXyD/K5eOWynygIgDCXTFIACjncbQZU
	zqVf0wGu670dVJHP63I80aK4wDPAJ7yYZBZ3iKDjU
X-Gm-Gg: AZFdTZfJA0mBI7x8xtSglcQkD72A/GirmygU8QhiH2k7TDTKaiaJqNFFsR6N3n4yuKE
	QUW6v5yh9pRESVDnVss5BN8mUYkUm/5Q3AEA3Oz9NKkfP1S2JVnlX5nms9/301+4p3IyMplHGl2
	hw3qcDTj0Bf/0qlJCJ1269Ap8Sn59bCRXRVMsfcENtNvYI8dbNlGq7aAAOzIYdObjCwiwZ+TJ/R
	viyURSHjFIHhAzDfZjxKYEJI4sZ9L5aCIhZu8Vw65BsZAhnFTT+hQSnKjDUyHDNM31LOhqn2jmt
	MNevbw5P7hWKnjM2f3SNymn5y4jOYxZ1TPiaJ3zs4DMPc5zSOfkJtVdLhMa1FlkMQYmxw/CPGR/
	CpDl4UKOM5S3yHVgL55cPlejcWV5XaAAMB9bF2ig8cLk68p3rU5wB0lEo92yI5FU+lpwbw2r5HS
	7dha8kbD9g5kTCkh9Lsw==
X-Received: by 2002:a05:6000:1848:b0:48e:412:3813 with SMTP id
 ffacd0b85a97d-4e048b6df6amr8466424f8f.20.1796866131058; Wed, 09 Dec 2026
 17:28:51 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
In-Reply-To: <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Wed, 9 Dec 2026 17:28:38 -0800
X-Gm-Features: Aa3M54oGfofxLgs_EApsM0kRynHETEveZWS3xQTWKiwov7U5dnAmOQFJreZOl0Q
Message-ID: <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andrei,
thanks for taking a look.

> But it seems to me that here we can simply assign to ucsi->connector
> without using any additional memory barriers.

I think we may get into an ordering issue there.
ucsi_connector_change() reads ucsi->connector from the notifier path
without taking any lock, then schedules con->work. A weakly ordered
CPU could see the new pointer before the connector setup in
ucsi_register_port() is visible.

Responding to the Sashiko AI review [1]:

- UAF on re-registration: this is pre-existing, since
ucsi_unregister() never cleared ucsi->connector or ucsi->ntfy. [2]
sets ucsi->connector to NULL in ucsi_unregister(), which closes it
with this change. I've left that out of this patch to avoid a merge
conflict.
- Gaokun EC IRQ stalls: [3] moves the two-second wait in
gaokun_ucsi_notify() to delayed work, which should avoid this.
- smp_mb() before read_cci(): this ordering hasn't changed recently
and a full fix needs barriers in the glue drivers too, so I'd rather
keep it out of this patch.

[1] https://sashiko.dev/#/patchset/20261204012637.2469388-1-jthies@google.com
[2] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com/
[3] https://lore.kernel.org/r/20261205002923.1370-1-getfeus@gmail.com/

- Jameson

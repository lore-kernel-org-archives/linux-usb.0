Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006486;
	b=2qHpn/60Tel/i16HiZ5OhtCKOCnJmqHVTCqdW6H8aqWxiTVM78OFwSGFwQwPBHHCnuk8
	 +IWAP9F2oD30MTvbtlZzJmlQK0L/axxmCnMQkGVG74LpgONEQLSsfu4zoywdwEM39vw9J
	 5ewb9XXzgigtOa1dkh/zKiyFrhXyZ3TrbqmnkxWPDgo/ZpM7Rfwsc3INwEjoP7/18eoqL
	 17GWk3PQC6IIoFAwzMQJ0B4K+yGalmOFt+zUeIhtrF2nSbzXULSiqq5tSOdMN2gESIDcx
	 MzjOcdhugwXfH8ICWtRL8/Wwy1J1DUlAQ+mHLqmcoIkyk6e8Qz4q6qPABbyQ/iREaZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
	b=j5d7xQKU9XpNVPwV4ncZth8Yp/NXRXvWVafnDbjSLExNW+gcM0RLjkhorAa1jTzfofsP
	 rCTfd5fIynnCkWQvSpIeL37hcDjfiHaWfi/ImXpM0y0PbgT8O2fzF7Z2HjQUAz3Vjxlt/
	 ATk5E830ipB1ax2oK3Aj/CxhSP+YEfW4MyBkp2J6E2URveNy6i0DtXgysnGP+8S4uZgyW
	 Ypsvsjazvjh0rReVWF3cZr6Lji/HHCXQTNmldTk+Zh/HTnaJoCH/MiJa1crzIFcQmXS5K
	 yAfvG1qYxSc8Zzq8jwKFFu7gg9EJPyfgsFduV5A2VtHNERVUp/d4y9xTtNgTZXcidVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0txmlB/E";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEEB606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEEB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0txmlB/E
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so1615874eec.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006484; x=1797611284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=0txmlB/E9+cnripnzJEuRVeOF3V6SS2CReNbJgRcAp22fI5+mzcbojT4SwS9nDObIm
         tI0jiEpLi5ucqjSiAh+6lBiwj26g2dNNoFlCR/eycB2rhJCwyQAoh/lc7dr0lH4wuutT
         s+UpvNERn9qiNKTpb/m1PNtVs/4/KVkECL3y52KnWDX/1C5FSPYXqehNId4rRFx8rXjU
         /PdZ2frWKj9BWgWO1uoOgs8fz+QcTk6mUwqgO5F40QK2TyFqExBOYxc+6O4CidofDwsI
         TWwBij1pRZ/Lsit7QOhXKLWBYgjasfvK2zUyIZL71u9p9SgdF9VW2wWvBB9ZQpQxVvpM
         +rtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006484; x=1797611284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=wAxqFF9wjNw+Z+mEhHT3u21ByLok3LSYiWbZfK6zX4Wp8aTgVkz4ryyqBfFzi1S/Gl
         Uq+75hk6rrumqDgxnGY2b0xis6BZheSmyP8ukUJDqAr2RHpfQ8fu84fDK8YPZCfcjemi
         vQPnfw+thLb23kPqnkTQoCA6pKP7pjGTejRLsXcI9CNruw+CdknPrT7K0sonMwHUhcZi
         dVcYVMvF4qRMnE+cGNA7yW0ICxHGfpqnyCNhm2VzrDwB32jeawOSA1I5ZbgzNd59CsxT
         Ep3BwCGZWDmLckXq/xrx+5C02VAzbDXdv+2AZVsPFYx+FaCANRZEaD87+pb9eJAi2WJx
         RLpA==
X-Forwarded-Encrypted: i=1; AL+hErFcymM0xb7ro0sNug3SAu3OJc7suEsJGcBx842SSmHNNPoQptHeeZ8csgAJYx4J8KPx7Wi/9li0tIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXT5Lnn/1kcruiogHaTSoxS4XKzjXQosCGxRrQ9oH3mK1Q7Xth
	6qdlAe8+9GmpbhK6qIuh3rFzn2LKFLpiFMPQ7EZwYSgyH1ALXi3ufFEP
X-Gm-Gg: AZFdTZcTKdzdwlR1l5KuDyPNI4+ozFPBGsLnZbLqTRCdmw5coHf2Ekv2D/k6ueIz3SN
	xelo0uWHo9b4JWmOyloEb+FerKh1GUQlpEJcCC3RVJJzG/yju74RJlIexXxPhyvc/pyl8gvBWC5
	YiPcf4YzLJlg47DS/lfKRA/6DKTZLT+9ULy+ddpGe4sTHmq7SzEs7gBTg+BARtIOVYVvXdYEG2c
	F24xSA3vPweZjtaEFiLEUwnXCduvoqqkMZfX4FRL0OX24BWQF3BKy3+sYQC/5y+o5vUrAPO8krz
	DXtodaw3wNnH7Rw6wHW+LF0oDKZrgsyFesJnxPRxS5i3IxSn1gt+FGfH9GR9/WNzb9rnhwmKpWS
	EfULF8ClKut6PCvodE73ZDjB5R3u3ZV6ZIu0rCG7gygbiONFU+7/zKrL74aB2CniP2zd8RlKA+H
	yzu1l0FBTyXTwcfbmMcLYTSUd5SwSMP5FRJg33pzwgcryplYX7ssQB/C9TAt6krwrOV4ssVR5pF
	/K0TFhaZLlLv291ZdT9Sbj3gOwF7M1NIwr9SpgX3kM6d+YCjHqbKMG3svObHZoxG6OB501ZBAgB
	cU4QXUQgCW4rd29zqzN5/zmDJX0w+oapyLx6X1bX/L+I
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr2876469eec.41.1797006484279;
        Fri, 11 Dec 2026 08:28:04 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:03 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 13:27:57 -0300
Message-ID: <20261211162758.2939006-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have been looking at the same hole. ucsi_unregister() frees the
connector array and leaves the pointer set, and
ucsi_connector_change() indexes it. Clearing ntfy after
cancel_delayed_work_sync() is the right order: ucsi_init() assigns
ntfy while that wait runs, so a clear done before the wait does not
stick. The spinlock keeps the exported function callable from atomic
context.

The lock does not cover a backend that touches ucsi->connector on
its own. ucsi_yoga_c630.c reads connector[0].port before calling
ucsi_connector_change(), and that notifier is still registered
across ucsi_unregister(). ucsi_ccg and ucsi_stm32g0 also leave the
IRQ up until after the free. The lock closes dispatch through
ucsi_connector_change(); those callbacks still have to stop before
the array is freed. Worth a look if this lands.

I will not send a second core patch for this.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

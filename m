Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064695;
	b=BBw8S5zAp9f28aPWvRg2lxqexYumjDOVVPt28ZiTJ8jRKQggLT6xF4ofT/YGBRwJ6qLb
	 pXIYkqwf17EZn/s43DMyl6oE+xJfyApiAaeg7hlm+PFdr/J9kQ5dD9BNKnIz4T2cT1syc
	 SqsRtOHINwLpGy3l9tZ9KUfrTxvsgz39+3aMqwul2WB06uIOtUuIvesEqyL7ouaLpvUSm
	 sc6EO+ORO/AcRuvlldnFgZGH2kACz+nSSWxrRNVhVAAJBc6M2j86lxgQTr7lXkBll50XE
	 8wGS6TqwDHDm6VgCx9u50FI3ZjzWMR1xovGPavPvPLg8kuB1gALrCpzWDwMyoWqKxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G5mp5eZRtYirk8WcIhUhorkUgvXCvp3kI3b930217Yo=;
	b=xc1sqeqmxpC6FUaaSWVv59lhds+aTt8kImCShM6KdGeVnIQ6JgDznDsDyWc8QMCSzaF6
	 WABfYVPp+PFJUTf4QPiGriAiGTg46mokyUsZPAcU64DsTRfwxDsXfGPiVRuil6F6PV8Ol
	 OsNbZ0m5SneOUklw/Jfnc4D8mYklM31++WGyk4TcTt9gT/tTlaa/P/75br0bFNCXDaW1h
	 MHCcUEWoiInpZ/qsEgfzRDhw1PjtVam/Ltg3ZUm5rw1wh8NoK4UNcH/g3Lj/BGG/JrEpf
	 axdvZo86hNtrxYSrGzigc0yvuzIhwwSmdsJMSFsS2yALB9TbQWdNqFsmvBvBqC8eXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8383C606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 22:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8383C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-86628f432easo875175a34.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 14:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064694; x=1798669494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5mp5eZRtYirk8WcIhUhorkUgvXCvp3kI3b930217Yo=;
        b=XwPFptxxpXVkQ/kBFKKoJUyS0s1x4bA6x6cAYD/nZNqWgxutVk3XkYZhl0f344cdRm
         MOAIhzmZK1eMg9nRQ3PM0znzJzpUYPytLOXccUevuDzxoqJOhyQ8n4M5onkyrNe+TW2V
         rA3+3MLFn7AXb4Uw0PFCq4HI0XagW2yuWuqLn3dL038/LK70TpGAX8Eu9AzBcQ6fX67E
         qkS2F7zkbiMP/72SYR5u1ZsEROapydyI41wuOoIBwOE/qXFlAyDRobHI68/Da6n0zLmu
         Fqgx4NqYERWPpoUEYuAkiUxwj2bay0oX2Knd/p12svBIcOMBtVqjuMaa5H6nD2L8e7hU
         fQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErFEwzh1nVIOe87I1Wu3hI+jpTMwgiXLqsPDWn4+CjXubCoY9AE8Dz5Ldk09RZ2uQPHN0nuIwjDkjig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJLA+s7eZh4MDazdtQDBUFvRbb0C7iPWNgxWqrMrSNA6sPD63s
	KQIxzOSXCDupj8L2kZIjoiirdNbg6jlrwqq+iAPLCzP7SRt82bIa7efl
X-Gm-Gg: AZFdTZedoS5TWUgZPM6hVi8JRhafZ7/SK2DKPzahAT8ubWapynoOVuqNOTG4Ts0cyj7
	p6nl9iWtyvyOUA4mIvqniMyDVTXrov0dg0DutloppMVL5K5HbBINSlJBsQQWZGvjrpuK2hv25P1
	rx8LYxM/EMIlmsTU7JNb0FWqWM3Et+MqraK9cG3nfk2ryHn2IPFjX2pUZJBJnaxxEYcfSoVTVKb
	5GbJBhBorm6zqPcRuix/Y5bBGKb4/bpscYVlxJrHEvEsddCRUB84zAlVKb5WHbu/tMD8DcvTD++
	KcbB11fDSDic+2+vJpHRRoc/92656rhnMptJYFAk+2gSbQRibh5KH5NpW4pIpnIEl1hGqwvDNla
	+3V7nPgsWAGxz6xNXURQvDSv7D0fNx21q3qsQrdtJ5ON76I9ZaTruUGFrve9NqmKZOWGEhP7Z22
	0nWvVMnIp/qnAgrF3Ma1TqDQ/wvT9gPeOs+onn4rKYwEJFqzrYzNVLP3wrnn/VEyMKIKRkGAT5l
	29d+LpmnGXtNGO75rlSjVA1eXrKJ55rhFtNqOwJ4Owp18ohB5j68QPMKqGEHP26MYypauaLV3D/
	W24kRLQDYia4ScAoAP7SxEyhMVlS8EV0DGcfEE2nuOwZ2cQ=
X-Received: by 2002:a05:6830:410a:b0:866:6ec4:db8f with SMTP id 46e09a7af769-86684002f29mr5775125a34.12.1798064694537;
        Wed, 23 Dec 2026 14:24:54 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:7c69:4983:8f75:9322])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm12999621a34.9.2026.12.23.14.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:24:54 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in generic_ocp_read()
Date: Wed, 23 Dec 2026 16:24:48 -0600
Message-ID: <20261223222448.2860298-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
References: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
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

On Wed, Dec 23, 2026 at 09:21:28PM +0000, Vadim Fedorenko wrote:
> This change covers the case when the amount of transferred data is less
> than size of allocated buffer. Maybe better copy the real transferred
> amount of data (ret value of r8152_control_msg())?

That works too. get_registers() is only called from generic_ocp_read(),
which with this patch zeroes the caller's buffer first, so copying only
ret bytes leaves zeros in the tail, the same result as kzalloc().

I used kzalloc() so that get_registers() does not depend on its caller
for that. I can switch to memcpy(data, tmp, ret) in v3 if you prefer.

Thanks,
Weidong

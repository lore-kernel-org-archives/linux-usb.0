Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895904;
	b=ZaX9077d5frODck+axsv4/2F8mq0NU86IISVck4/PJI0Hol/624uT1IrEKHBqqGJ2tXW
	 1ZroA1My1dpJENRIa4zjYhuUXxfqNdd+vBuW+7cDXsV5bEQ6VfgLtEZ7bvKYpqBDRaSgT
	 xOMEyxFgsH40ciyfguXYLbpjRQP86IydRR3LboO50xP0mIttEGJqicQ59CzfskvR1N4YM
	 EgTDi/rQw7H0DrJkskykc0ok9FT+vkCDQN+1wVukrfv8v46LmtdvmU+67Ut1e6n6rJcjX
	 HfT/Mitaw8etXiLvO6Cjz7j6L+ghz1RPuQ/NNoamdZWIoM5/t/j3HiN0BJcqiSo1nOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895904;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sfmoQxlK+VMYSP5ojvFNrdFgYaOGdiGkVqrYAI+lziw=;
	b=ncRakGA3Xl+VrOL8Y4HDgQxn1oaVXmriv2n+JpnczbCQ+zAc4MfRklgfYY72Az9csJWj
	 aAP9gGZ3Um4BLEVaszf5sCKNOkDunu/Va09w920aB+dv6UaArBPkGkxsaU6J4cAhrDnnA
	 D3EROpRcZxKNZZ/SYMwA5y7wZJQCLzZdXXVqi06ff0IWglMCJmGH1rsycnvMuEA0I4GbQ
	 cyTq7lPI/TK6f5+POPcLH3yUHO9EZN/v3hISNw82JqPsONb9BufRXeGRpXjOZ2K9Bo+TH
	 Vhx4y9riRsc1Ey26PjUmRTSMkIe4Sr+uBLmhMyN/yjDgslBso8+rnt/4FYo/lQDt15Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B07606A334
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 23:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-71df0a40c97so87636eaf.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:31:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895903; x=1798500703;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfmoQxlK+VMYSP5ojvFNrdFgYaOGdiGkVqrYAI+lziw=;
        b=zENAtVPTZ7oiFXbd9phuGdbQkt1byoliJot0sJDqjIh69jfSp1PVAJsNEAHpWtZYVU
         s2h/wT3HMtHa8vGCyDiHCL7sTlLtrL5MNn2DQBuRRa4tKm3C+vnUwfZaZCZPuDRZ3HiJ
         qmCEo9TdDkr2cVHWf5N7N6QXt1+KlGewccCMW1EHOFENJIzj3yuvjBqjUUULjhtuPSxP
         8tXVAUgpFyEofuKyHF4cOoH7PvzLgz8WK9rNu9l9t65vFFGuZeFuoALkz7Z+hQ+aGIZX
         ucfirhWGX4QTCY6CXhZ3rel4qqSnhgU5iZaHfgYB99WcT2C3AaXxbEEobfmrvKx6I2WI
         qxVg==
X-Forwarded-Encrypted: i=1; AL+hErHWTdR/Pb9oQsXzQE368cjwaCWFKGFQLE9Yn/TBI79ia1ZAcIlRCvEkcO4TTd16ZuzBQQWJZ4HMd50=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd5oXxLcmnmHbU0nwAQ8yR1SZ4nqzEzizSaigRcbTtZPoGJrsh
	tofIvPRKV0TqWtYgSd8eJkSAVrJFQXL9NCDqghyjluK0Mg7Fs1XERSLA
X-Gm-Gg: AZFdTZeCVkaHz3mA3bCd8u7m73OmHowNcwYrTRQCDOr0OtOorqiNyoXLUF7X0/v55tA
	U3MlekH/UtnxYrQadqUiRW1WzOBj24AZ86cRvGyieGdHH/jdSH5JkFsZU3z4Fe2EASyfXNHGwxZ
	otiE4KAxHPhW+ihL99ITqrNjRbjfDar32nIaTeuUMm2uuAQHpfn2Semn/CF4f/AngcPjE7YXf1a
	T1YClvb0QQaNgrN0UPajD7VNjzJPcqWHwnxAfhHLlgn5xtwjO+Qj4LF4eTOigaP1MALvDl60Wda
	x4qjwhmHYxJQZxiC2ZPzmA65KZGdt31gB2++Kge9TF5tbr8Xk3MSZSnES9LGi6/H5S+e5pCvLas
	BWmUA8vE5l1e8O25geapw17Hx+f19tamAKazHE7ND0aB25XVpAheQCnZTlfuDFeg+r8ETW/4rCJ
	+PKeXx4yceKya946akbkLlIWttB0/t7LbMGQUZDarZckg43Z6LmtaG1tqTmcg1jHhuNuzz2EyvZ
	Fo+V7E1KhEeFEaJMlBMO2vtWJ24S9jmp3+WbQlNkJghLHiqA7XBaWtbEAgs4quzW9foAejXCfl/
	cg4M1iRi7ko4DpFcHYf/ZDwRdtSUG3MK0Llhqt2XALK3wu4=
X-Received: by 2002:a05:6820:1610:b0:73a:6a0f:ef2 with SMTP id 006d021491bc7-73ac5aee957mr272810eaf.40.1797895903233;
        Mon, 21 Dec 2026 15:31:43 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:d40d:fecd:8072:9e6f])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm9477053a34.4.2026.12.21.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:31:42 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Joe Damato <joe@dama.to>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in generic_ocp_read()
Date: Mon, 21 Dec 2026 17:31:41 -0600
Message-ID: <20261221233141.2933031-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
References: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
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

On Mon, Dec 21, 2026 at 11:02:10AM -0800, Joe Damato wrote:
> I looked and all of the callers of generic_ocp_read pass in valid data (unless
> I missed something), so it seems like the failure case in the commit message
> is hypothetical; a future caller could pass in an invalid argument and cause
> corruption (?)

Agreed, no caller passes invalid arguments. The case I meant is the
RTL8152_INACCESSIBLE return. r8152_control_msg() sets that bit when a
control transfer fails, without detaching the netdev, and it stays set
until a USB reset clears it, or for good once the driver gives up after
REGISTER_ACCESS_MAX_RESETS resets. Meanwhile
rtl8152_get_ethtool_stats() ignores the -ENODEV and reports the
uninitialized on-stack tally via ethtool -S, which needs no privileges.
ocp_read_dword/word/byte() use their stack buffers the same way, so
zeroing in generic_ocp_read() covers all of them.

> The patch is technically correct, but it seems like this more like making this
> code path more "robust" and I'm not sure it's really worth it tbh.

It does need a real transfer failure first. With INIT_STACK_ALL_ZERO,
the Kconfig default when the compiler supports it, the values read as
zero today, so there it is hardening. I can reword the commit message
in a v3.

Thanks,
Weidong

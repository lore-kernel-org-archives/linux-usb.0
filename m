Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413164;
	b=vKDi9YqQkOOW6HJH+KTmpvSQP0CmsyrQqhXXW1f9ZzgWNUic0Wv4ZNSnQaOEAbSBKr8l
	 f7+6HIJChDlZHCU9J+lNmYouvBuYSYJQJEeuhAi0JjgKevonaUFhdqIOGTedJiGfgK7AL
	 x/73AkNiH6yWlVdqvKcFZ/n7Jj+iRJUcC5SpXOnzepMTeqPKkJ7Ln0oFixLJJGON1X6f8
	 kqGOmk1SXaKclg9u8r+nyvoK0tIN9PsuKVs12cjB84L9kP9YTXAm3+I62Ey08J1c94dum
	 W0U8cIo99jeJTr/+3S/ooewsLRjd+ZAPpPq29AUEmbod1CTuJE69RlS2hw3VixRpMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
	b=yUGUkmGi1hwii9rPrthB+Rn0NohrfPP6dMqBN0qC1uKQUX4OqcnLk6aVUBNHO+3e9qLl
	 deyQ53diDi5pYYY1LDnIory7frZ3ge18A5T1FCQQpN4x4Dx79GA7uwT8Zxz0Q2OfCzbOE
	 8nMguJXiZfKmOO6qWhXxw1pVTb5CPvtV8nuOjE+Ue+D6mVWncJa2GLcS6yfz439J9I+x7
	 U0YPsf0hsuPpeW4qtn/5cKxH9iWVEmuHfelAdkEKS94+zDkwfP5RceEvGKFLBf8NvyhD+
	 FSlRsiWtOkfDhQuoC1oh0mGJBq67k1x+LCVn41PQleUwLvyCJgqp3gFslj0+b+gs1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jn6giBiV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BC1606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BC1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jn6giBiV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24955695e9.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 15:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798413163; x=1799017963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
        b=jn6giBiVa9ZsRXX1/to6Kkze62oLK6NtIbM8HunHbTSswQwyRfkTb8MvDT6VZyNRqp
         BP8Sw/Dn5we8HGe+AYBsh8qyVsBvvVsKnCIVNBoNdxKvZEEIvJefMpMNcsZ4p90190hq
         qWFNndI8qc5K6er+pR8RxIGRhN9Mb6yWjcc8elo/l7isewIPwcskraZqyzE7171L61O0
         hIpWjDfOnRL6U9aRxayuhSsL1peqq4IXECnqdPQRc/cRFFTQvuluyfl+zWkgV2kajm7T
         OeyxO9IWjkMxXUTwS66XRb9cBTpoKYIWmf+TKSYXXqNlEUPiPn/CE5QABxVimtkr+1qC
         EqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413163; x=1799017963;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eETGzMXCO2LOvSduoHtLsKZMKIuhXRbYt87N7vkaTsg=;
        b=AOYH9OpYg9CWvggCW59bQiuFkmLiIxaNzhtNBDwFkaIEjuq6xxit1X4jw6sBBxz9J7
         2BAIo71Js+hFZnQr165ElAOIER5qVd1HkemRv8fN34fdli2o0nFbtbXy85/F3JO/Jr/q
         VvMOqcrTGMdX/MGXvIo92gMeI5EQS/GjZrwP03OSXjYjTOF7795YIukEY66Ysqf7J9Pj
         J/Ty+UQWoO6JL4GgWw3uIFY7f2tZxX2Ci7jGjRn8Fb6bm1mBIziZ95cEwiLD6YBt4pV1
         pIBsFnXdEzMCYhoqEUT/8cqeH7N9keD7qKxj+UfE0Hd4m0H+POlqjOcl7r1zgfN8nxaa
         3a4g==
X-Forwarded-Encrypted: i=1; AL+hErGkMpXZy+cHeNOLiiY1+oT+sETiT030mdnFx/IceUY/kJU+dp1e4NbmqAn3/Om6Fu3wJWVUyqKtbEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0ccoVWd0vWd6vvC6Zwn4HeKT8g6mgTgre6j5rqnFtxqACVOC
	+4qNOHgvYBwgOL+REhvi4ueFrBx8RV6C8flG+0z3jX2ss2XPCorMlJ9gDK7FrWpCpJ8=
X-Gm-Gg: AZFdTZcGZVSz1a5sYD4vimq/6jWFP0ATmCJpKb2zJWF378MXvY/RpYnUAF9lwqv5+ob
	lI/ZYEg5ye6lT1mPTxCOzAPjjZ25JJ5byxkUDZwWSc6Rl6n9me8vMijftRCM81zr7ExFGDAhbUk
	BdtDW1eAmwNPbKxJ/CLi3tuPzWvpllxvT7h1fU8QhII/zzLy6Vo9wyWcaTDbZTATUl+hc2+3PL1
	BjT4RVxrgIhq6o6vL+zxlEmAdtb8vGRDK6hnfFWALQVNIv8q9LbbxjXvv8nIDjXqIRuWpmw8b9B
	ubpjvTqi1MFBTRXoXiGNz+W0ZgirTurKvrtupsgHQKJfqN6TGItbOPu3wC9qSuT3Hkfk1dn8Txo
	mbq3QGoSMVHEEWCRMMDtfa/QtkKSqGtlPFCiHvdWy6MyqgAgjiN6sHGv3qbT1Xe4qMC9hu0xQ22
	MgdXTuBmaxdS8HEqXS+oHeob4f85ZkRbiN9/YUyzySfddjU08DKE9YFg5+NDU1cVBKUwHZmfz0f
	MozM5DcWtKTUHp5G5S9zFdMO6T5fmWwZK7Rbwtl21KLkpDrLSn0pSxLEkRNcFbjfBx76eEyQN5q
	JD+H6/VsMozPgG1xYYSZTuy82pXnE3En42oBb/rlw31CpL/rIwgc+k0RdV8V2g==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr39480935e9.28.1798413162673;
        Sun, 27 Dec 2026 15:12:42 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm649658245e9.3.2026.12.27.15.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:12:42 -0800 (PST)
Message-ID: <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
Date: Sun, 27 Dec 2026 23:12:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
 <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 06:44, Vladislav Poplavskiy wrote:
> +	bool				wake_armed;
>   	int				irq;
>   	struct pmic_typec_port		*pmic_typec_port;
>   };
> @@ -178,6 +179,8 @@ struct pmic_typec_port {
>   	struct mutex			vbus_lock;		/* VBUS state serialization */
>   
>   	int				cc;
> +	bool				suspended;
> +	bool				cc_pending;
>   	bool				debouncing_cc;

Highly suspicious adding of three new flags. It feels like representing 
a lot of complex state inside the driver.

Are we not reacting to events correctly, does TCPM not handle events 
correctly - a plethora of new flags indicates one of those is true.

debouncing_cc itself I think with some work we could drop - since we 
have a better view of the hardware state-machine regs. In other words, I 
think we need to go the opposite direction to adding flags.

---
bod

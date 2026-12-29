Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552322;
	b=sFqV+QIlPgmKOpQoI6wM8F+gdQEwMATWyjjRUYuhym2sM7Phljil7ZhtQ340Qn8HapqW
	 PA65J+6DJtPHgQl5AG7qtrtLajSwPKL5e4J0IoVNDKVj2v7IUf8lrZ42A5fM3ngA/gfRv
	 eqVu2RDRvY9iUuKqrfKh9DFxn/+bjfGWa4ESVYPWNyI6T5cCbuIYw5tlRG9of1I3/oixB
	 S2IGQ/0Lcjk1ydu2nrYsu1qTx5REJRvQOWbStEzNux82PmqmBdUUvf9sd2KTSbn5tFl5D
	 tDS5QsS9vc+5l8ePEKqMSomjLPT75YZay8BtZDBXv/JAO2cACp8STe17vbvVoAHWxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=86ZtZlXjyzHOR6xRZCQkaP+fvwq+Qy0iwz/T0ykMG1c=;
	b=HsU8pKwc8ZU3ozkTP2GgUULiGlAQSTfxMHNc3LC9dTzUXyd8razz87MXLxIp1DmB1oLM
	 +DpXXTmszPKnQ2sgk9C9VGOXlBWmYwaEZBreXihnr/MX0hSK3SEP2/UK8kM1Xuk0I+xBe
	 j/h7rH+L9GLXYhmJ63QN79QRMeX9h1Q5HwTZCqSv36Jc/GGE0ejf9YQeZZS8QjbC19bMx
	 WbosTBfDdbpr1ivpPw0/DXYWvrUpDwrG55X5xpRgWAE1DanLL9F8l93DNgQkSwpyVTUgN
	 1sDJz9Rt6Be5v9AqYLNw8q3kJYU1ZTaQjumy6ClOFK1uSrkPkPSfhKqBZTnSpHdx5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EtSfg2vL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B738606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 13:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B738606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EtSfg2vL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so37209665e9.3
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 05:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798552319; x=1799157119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=86ZtZlXjyzHOR6xRZCQkaP+fvwq+Qy0iwz/T0ykMG1c=;
        b=EtSfg2vLUKp2VfkQIsIWjWypmVfVav4oLrU7lFXss2o25z1JUd+rv7A+tUILVAE33Q
         B/6tQTqsuA0CP0aE77ryEvEdS0JjpaS9qB2m9yua9WiXOJ5zoVlv5zS0UtYw/8vv2Y2h
         p9WllhJfXsT0DBznb12PKcAx3VkGbm7M+jS7PqRx31/Yj4J2bhCy9vjmvPsHsTIO+Rrg
         DsKOvF+1v7ER/viTr+VwAEjFJ5am/Vpab3bfWqlsLjFmb7rX7gWBfNR6heVNxZkf3yqQ
         c2V8HXjrw3k3hsOB1kb4qjlsL23ZWHw4F01CaHgOPF0rB1OvFzLwbk1r51aFvQGM1UE8
         Ze7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552319; x=1799157119;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86ZtZlXjyzHOR6xRZCQkaP+fvwq+Qy0iwz/T0ykMG1c=;
        b=OUa+CwrnBq4uOx9LnWyACtqqAiybIuBM50LoMez/3JPKaCEapaOxlGcgCCn+jg59+h
         mDYqqhY09OLXSrqafjAj+y8WPY6/vRw5Z2th8a/9jM+5DnmBdaNHlWzni8HDZY0B/5xZ
         w9NKDJDxWm/tczeHcvqbA1CB0lRXNbrjw5IF4zUTq9J0XvXHeGg2M6xnIU7idANpLgeD
         KW60xOMyLA6NRXS2UO3FIZjFprg2GtnIhD5khaEpsFodLG/6q6PZbjNZL8lN+/S6h8gI
         c4MQ0syHuOmZTLm3HR2sUDjEJBPVQqn6djbqwXZXcmcpw2p9DQ1n8ieG0lk6VbkNisQQ
         smkA==
X-Gm-Message-State: AB4q+uGSbn+k463YfxrTwhKhlCmvo3T3dQlSzNXb5DYBko9ED3fbUZAq
	hpEx2H4X6czroBi+/JJ6SqiWvgDSpiH+bUnapuPlWoQ02SLHnZCEOq4wp9v/talYgV8/WQDUWdN
	Wv2JO
X-Gm-Gg: AZFdTZcsFVI+PM9AkRw1HoSmUd+mcnhrWCDKM57oWGJIZvlTR+oYUQhp5dKMGQZUJ6e
	1lxpPBHTsqpGlik50PzwFRyxVscFiUNlj/sVGbSMRjcbvgewNA/HKZpgJJ0dCHF4oE4mBvYPQu3
	Rf15KuffpMHA72cWmQe/StDWCycarPeJ9eKrES5qdoQ3WvtMJhQJj/1miQ/zIy02DvdFp0pEXQ1
	UKOFhdelDUBe01enKsnEGCe/P07RFih8+C/nSl+T6mYunsbD6DQE0is3Fx7LVqkG0nYWTTwr7WY
	XGcGn/irv++x4OgBBssbL3ugcD9WCBxK5NOz0IgEp+k4jehz4b+IUIKkERU2Hbt0cDTecUd4Hhk
	4fR7YuPzf/h6MHg0iFhaOdrCUaxC29+bXjs7bgForvYm/14FDDxKORe7cYXuUeAaMhcnVhFV5uB
	72lUpdSi4SqIdKwBSK2RBMcQzhJ6WPvLRy4K/xdi3d2oVp+dOUDZaaef74LZQMMkSDA145S98Lu
	o2hE2kV2wpPXVOAcyoerAdhnxMhX2BG5cGr1A7CtxLFaQVgrVNmWEbWfhRXH3RXeDDdvC8sCwGr
	sZvNCbJDX5I0maXVfUwNPpfQAKQ+wq4eoQq0F31I5QJHmOiQuFvbeJgrh6holkIyAyAl0R4xG+6
	zdA8I//QcTvlTHoObSw==
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr371746965e9.28.1798552319431;
        Tue, 29 Dec 2026 05:51:59 -0800 (PST)
Received: from ?IPV6:2001:a61:13c2:9c01:47eb:cd1f:a3f8:69b9? ([2001:a61:13c2:9c01:47eb:cd1f:a3f8:69b9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm576143725e9.10.2026.12.29.05.51.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:51:59 -0800 (PST)
Message-ID: <ed8afa8f-9035-464b-836a-770dc4f71c9b@suse.com>
Date: Tue, 29 Dec 2026 14:51:58 +0100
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
Content-Language: en-US
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: USB list <linux-usb@vger.kernel.org>
From: Oliver Neukum <oneukum@suse.com>
Subject: website http://www.linux-usb.org/mailing.html outdated
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

it points to an archive at
http://dir.gmane.org/gmane.linux.usb.general
which simply no longer exists.

	Regards
		Oliver


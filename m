Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960597;
	b=seaDZOCScdqe7031EOokBz+slu9meLK1klcAyETe0V5tDPURQ0sU2m2UIhkHIW+YRUwU
	 82lRCFasdXqZ4tcXSFUwVrE6iFdowqyQANSrjNsKkm+lkUH693w2K2EEQkAKnaCp9f3Z0
	 mfKm4UsOHNtSokDCtrPNmO7xMmZWflM76ED9IAr/PE3bEqRSOrss+wbtHuTg6J7koo2Aq
	 wE6XdgHD5ymfKc6HQwEeqNuhydbwoayL1i5xMQZ6oq4m6OrK/vB34hV3V2ZCYW/Pu7rDi
	 wn1G+uSyOvPlV52CYGb1MMnYC3ljiDIu5h/N6zKdahk+Cd1k3Uqgi0cKp4Ml+l/WZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iA4+0y+F03EFoSKu4AdNl5XYscNBBKmQpcshAKjmi5M=;
	b=18wSjlYpWct6vjIiLc250J1GVcbJmf/zUq3PTAwMPozSe1kfuIEloCsnduvr5jFEUfiM
	 Mdox6FRIUOuLI0gOTNMpGwOTMDFDGN91Y2f/HrPuC/hsMuO8RMTSBd2JrLMfYFw6/ueje
	 w3cQ/J38K/hJOvKYn/6EG2M+AYQ4BNSJiad4U5E6OdnifPBpMRdK1TEgE8dz68u1HJAMl
	 /vpsFe3bFX08AGO4HA06ydXU8rM6rfJ39QkDqZDA5Kc3RWKKoiBUXCes1TIIat/iPzXoK
	 f8FAB2xg79YnwheHtgTVSegIUS8FVtHaQN1unhCY00NsD1KnTDQYkD63WtAN79TczCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F19606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389b2887035so481429eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:43:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960596; x=1797565396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA4+0y+F03EFoSKu4AdNl5XYscNBBKmQpcshAKjmi5M=;
        b=rmkVwycuQ1oJWuaQBQ3v9MC0HymCQhR1LXSAaM1KiBzEq+PrBaOt6nC/VuKONczELE
         Z4ZZzcBHjfhgWSj1OhKtaWhedX8r8rmJJisbGjPY6ZRJiYZTRCpKhxvMWwptjH+uuowv
         RAMpyq/AY3wMOHncTu/Jd/NA/C4W4ruMzSApEBf6Ytm3cIT4dSxAHO8AZmhN1WkbYOn+
         D+mymRD5JlpNrxGAkpQLaSRwAs4t9opV1u3Dn0qNOdjKbHzY54R045AmfoyyWAe1Sl+X
         XTs86z1ESosj870VZKSYqgwjrZFMROiPCCb/3B+GI01yNTTQw602C+nkvuyJ8wJrwZxJ
         Z7zQ==
X-Forwarded-Encrypted: i=1; AL+hErHKs6IKF897NkivEgSfu55NOd2zZOb5MGTjymjfAskv68f4GJ0u1tw7EZcchuiCv6mdGdkxTkFIVVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9BNyKFOOcAetentT38fcLS6Xvnm6jSr8Wr2VKMzLGF7wbvcyH
	Bih/G3S4JjU1IhtIbw/QVtH3X86dvw15f65v10wQK9XOeCWxhk65T6yK
X-Gm-Gg: AZFdTZcWnBPS8uqheb/eIxwUAJuXZqcEMErr0yVelZruTJr2OpWJHMfha/lZMfs39hx
	VhA2TaFy71a0B//vjs6SujKW6Qx+5A7ARf4pxJ/X20Fh7KYgR0NGWDo5idpgFeNGKDlrAOlfZ+Y
	ZxxOUUD2eQMt/rWG9B5QUPW5kOT8YU1TjnEBmXG9EzK05n2Vk0LYRe0sBFqxgxfliVxnFtvMBno
	YhQiA3oJHaZTTXBIDWtwYLA5cgMXTbMABvJMSnbCJhwLWmEZZ7Cx+h0+Ehktk25RRb6//hdYkDA
	3GMgupDZyc6dN5U4396/obEJ9C9eTtwmMHHm/wE+S3tVLFNaqfatvuEM0a0Yn7cnji9Jn/nUxeQ
	jDExroDKOmm9OHj6wrd9pHIMSFFkE7CnbbqRm/UwtGAOxFQ8QshXEwU3CYIzROBacmuQHi32Zqm
	BVj4UWExj6i+/g2XfU+nxitaIhi05OIMLMx8OhlXJSCHv5eeogAEIPZFIe6jTiKNiM52w5Fn8q9
	zcaRLsNrZloE2RSEyQQjh1PS8k/vetnl1hI9dRuCETLknL8Z4D6+oHVCYzSFA1caaNnl7GutpK/
	1y56+9x1YOCsEJHAgWj/Slb9xP3Lok/76dfvsQeRCu7OYNCroI24hQ==
X-Received: by 2002:a05:7300:7b8c:b0:389:d38e:935 with SMTP id 5a478bee46e88-389e3660e6bmr1402744eec.29.1796960595480;
        Thu, 10 Dec 2026 19:43:15 -0800 (PST)
Received: from localhost.localdomain ([2602:feda:f39d:23f0:b577:60ce:924f:a91a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1174320eec.11.2026.12.10.19.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:43:15 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: shuah@kernel.org,
	valentina.manea.m@gmail.com,
	gregkh@linuxfoundation.org,
	i@zenithal.me,
	bgmerrell@novell.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com,
	syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com,
	syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com
Subject: Re: [PATCH v4] usbip: vhci_hcd: time out unanswered unlink requests
Date: Fri, 11 Dec 2026 11:43:07 +0800
Message-Id: <20261211034307.1066316-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
References: <179618252653.6035.16935625331395123264@kylinos.cn> <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Shuah,

> Is peer usbip host in this case? The device needs to be detahced
> from the client before another attach is possible.

Yes, the peer is the exporting USB/IP host. The client still has
to detach the device before it can attach that same device again.

> Can you describe the problem in your own words and why this needs
> fixing keeping usbip use-cases in mind, especially when you are
> proposing substantial changes and now you are up to v4.

If the TCP connection stays open but neither RET_UNLINK nor
RET_SUBMIT arrives, usb_kill_urb() can wait indefinitely. During
enumeration, hub_port_init() can hold address0_mutex while it waits.
A different device sharing that mutex needs it before it can use
USB address 0, so its enumeration can get stuck too.

I reproduced the hang while deauthorizing an imported g_serial
device. If an unlink is still pending after 5 seconds, v4 tears
down that connection so the client can give back the pending URBs.
The v4 race fixes cover URBs still queued for submission or being
handled by the receive path when cleanup starts.

Thanks,
Hongyu

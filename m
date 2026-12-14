Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234453;
	b=pU7AHZD9LxKkjk9PWpdz9AAWHo7hFq9H+jq0niVQSYr5g+3xCuBswbDk7c0aQiWvcdM+
	 qv9SB50tfzOgz5Q98ylfsU1vWHkKZWZSOJlApMgI3Xfz+OmBMZ1sGFuGMxZIqABjcTksh
	 7Ww/qXH3OFIovT7/+tzNtRf0ggBSpJmpCBNNMJXqko4bytYxPh++bfJyQpSZ1s5lJ3Jsg
	 v6Cez0h+GcyjPPXxK1tACwAqBn/hidY4ggToevQGGMS5m06fkqs1yOxqXiXhCTkfCy7aT
	 P7pkqvcOCLhWypySNLLGmka/3KbUV/L+3eTnbcC0CIRqaq4Lti/C1IOrH2T/mVl+BGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fxwtJzxXKAjhRifgi4CxcSaS9ACGt95ykp7k7LNw2Lg=;
	b=Z7bhIdQt3bS2ibErpHzdy/Y7wqxcwr8fEgSu393gnSfeMWmeaFl8zGDvonBcVftlJFWC
	 qgZdguKkNDvViXb+MUTFsGUSthSM9ato+ebDMjI/gBzXZUehBFXeLw/WS3jNORFrAGAdF
	 ttIdiaSTQ/6Ns0YmFjZCQ7Xm6K5Il7Hzo7H/Mq+TQtQ3dkYRRyG2rzBlHV6EdDEemSNch
	 0GxhyLGeyPMmfUAR0TjT8A9yWUaX0/0lWMJCj9ETPZmMTdc4Y0rK6W3sSD/dSquxSxxsL
	 wMcx1I1hDVzZiYaKoPV6EB3iIKS2tv3a8hI5mVWZerkdnJ6mS9FofWTrpinPbYaJhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIGkl8NK;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD14606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIGkl8NK
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3875618ad88so233545eec.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 23:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234452; x=1797839252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxwtJzxXKAjhRifgi4CxcSaS9ACGt95ykp7k7LNw2Lg=;
        b=wIGkl8NKlRXYF6ZYRoSW30Mzsss2mY2ubTdLvHAUkBHE1ig1rOZWjWnjhH06x9elY2
         kXNehHZJIjM6eELFWaOS7G6DOLH3p7emh3sE1lHxfK2bs23XY7vtPTF73feD442OVMK2
         Qr1No8e5QIn+oK0SnicuO122jpNhZdobY8/L7opw9/TzedCeOb6jiUmw7TvcE5adzIsZ
         +RT5X+HlM2gAvICDus6Zqx0Di0JW0mCuCjuAJxsVhqMiWluiKUm4eqD5CSkrcq71mRB+
         C5CBUfL861C5Q/Fag9+05hOZOudjWOqxDUXxmfvZ6jsv7cs8ISoPVtavknmi5KgnugPZ
         f49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234452; x=1797839252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxwtJzxXKAjhRifgi4CxcSaS9ACGt95ykp7k7LNw2Lg=;
        b=P8IPanbOcHwi6DIJs+3apcZPB7P9N8Ehef6vWjP+XedZZm8NEgWcYZ4tRmnM4e4/xv
         WawmZa1y7MJ+97whKBtotA5W5ha8aiKZnzXLuxWUsVQENaYXtpS4G52tuHAUTLE8dCtV
         MF5FlY2VQs51zjU9jxL7RKzFl0RIwhVpxr3UmNMvNpbQ1ljIhFY5XsZpkBLr7O+RtQBr
         63+QzANodW7uLsBT/9qHZzEaCD1I6WRKUB68sfpyN+CfUPLeQe3ewSQPlv7t1jR1RSB/
         b22DL+MZ37TJSsfJ7/YK7JBJrwJytqWUtSQkzlKL44btT/K9UrCXYDmhNPxYLWNniRLv
         /AKA==
X-Gm-Message-State: APuU4Z9fg7ebey6bqsV4NQq4m0jDNHTEchi8CDJqjC/JkdsYj1OcekBl
	9w1UDUctCfIiUM5bjTtf6We9f5wUY/8KCT7qfxSQwv3ntbcOyPeS0UH2ActLGQ==
X-Gm-Gg: AZFdTZetG54eFHNR8Vn7GBC8sQyBbCXiEiGvtDsjOGCcjMbtaT3xSRsxNrAC+nJD/lF
	DjhmpByMrcC3NGohh92UIw1psNGmXOMmYAMfjlTzDDla02n08POm396EWlaafTl3FC5p/Syk5H/
	Sk5PgiVv4st3766HlsOyWvo028IAol6idu4X+YnBTf4H1LInlpCDi9ODsTgjA4oZ+JNdt0f7+lP
	5ti77bNeVzG9dO6c1wznQ7VKbIhdHF8gXlOFH3LJ2oak4qgfxYRFt6PIx6DSEtkqOJ+/wqB3JJ9
	Pai19dcd7y05LlZqecIOdFOoXeE9u4z61apBDI/5Tw244L9QwlGBjSr4G4ulapaiKQcnSD3Mk0p
	DSJpNkaNGTYPFHPFlQEkKFbtRDspDyHLXqZvkNBT19VgdAwQEe253zpqM3TCWOe7mgvIlbuGVpV
	gakJPk2xBEdMp1pmd7nuuvx7hF4e15jh/34DKlYEFNHDlgPPG6YvKvirp70IS0NngY8oPPiJYdn
	f+9pNdSQZCGmUbXfKqRpPXNRBbGBBbmn9MpL1udIiGIEfKVExZis+FuXGMXQq6kZUHYW942wO0N
	ipNM2+uQcFadF99MKYYzfNWgOyrpp/U=
X-Received: by 2002:a05:7022:b141:20b0:1b7:71dc:8d6e with SMTP id a92af1059eb24-1b771dc9358mr3339114c88.2.1797234451890;
        Sun, 13 Dec 2026 23:47:31 -0800 (PST)
Received: from tdesktop ([2401:4900:1c54:6b29:7656:3cff:fe86:aa33])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm19585246c88.0.2026.12.13.23.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:31 -0800 (PST)
From: T Saha <tsaha231003@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for YSPRINGTECH mouse
Date: Mon, 14 Dec 2026 13:17:17 +0530
Message-ID: <20261214074717.29978-1-tsaha231003@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214054837.25070-1-tsaha231003@gmail.com>
References: <20261214054837.25070-1-tsaha231003@gmail.com>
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

Hi Greg,

I prefer not to publish my full name in the public git history for
privacy reasons, so I won't be able to submit a signed-off patch.

Since the fix is just a 1-line addition to drivers/usb/core/quirks.c
(10c4:0005 with USB_QUIRK_DISCONNECT_SUSPEND), would you or another
maintainer be willing to author and apply the quirk directly based on
my report?

Thanks,
T Saha

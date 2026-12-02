Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208056;
	b=NoT/FzHeeZ/KS24e59TKbjhtHnkngAkT+xmTukqU+OpWQzsZKrP/J4WzPZMKJ047Z8UR
	 rYyzHXXXtQmW7zI6hh9Zv6TQWOwZtg0dXYs4JDIWvlN16mnvJVpWxMn1bJJ1O28K0VmWp
	 hgEnhDYHKpgRW6D7NBUMfiaduJZXn0UdB0HUTV1WRFmNkVhpuTvZd4u9uT2tMbRkvosR3
	 SmeTdpyaH1H095EMnZg6/6tKZMm4JMZR6SIDzCkpskDHS8x8MMcIyo333duFw2iS5mQn+
	 1LL1ymwTbZ8b/Sew1DwtUMWVLyAY3rjKWmq08vLKllgQ3Nh1RFfVcZy1MctZg9yfPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
	b=vOp0MOUqZC84O7CwXP6B/dGoFsbKBbwjE0kzmN2372k4jTZs6Q8qvdFzCy73KpZNHPxU
	 U4QkezHoxk2ARq24qhrQpn1V/F+SQ2mFaHzxok2LwEJIe+PyeuTAWCjRUDiWMVykuT63K
	 QKPba1br2KB6/suud7qdd7jgRgFeyNXS0MHc00EkiIRT/nTdam0tNlgkMH3a3Ju8uuxZ8
	 9zpJQw1iPwPJ07sBvCCNBYxd0t851JJ45shQElXHS7zl0yGHXdlSgy6QRdtT5tg71M++k
	 ulp263Aj408ruywMvdIcvKVDTW/lHuPVt43ZuNH5qB3UaLDKHN5djqu8xfPIDw7ExAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54F3606A68B
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 10:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54F3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so10458096eec.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 02:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796208055; x=1796812855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=a2++MbJi3AEABX3/p/2b5mdN+7gHIwtxV7ZMNP0C8foJVfcDn9gZOG7w5ZWOyhpwsB
         b0o1mrIDD/jywRsvxYXduSn7zWkZxwrHNnxA5AKJVyJ3nP65nHOU8jX2VYSYOfgTGrPg
         wMVAOOoT7wHAxwI2g1xt3uIs4GbvD58QRVHI37RvuosmnEKGKBqwup/Y+4yQxFL6eObk
         Sya6TQpl8MfadUd8cXZ4rv8A/WJcqNXnWcfmlxdq0TUXKRcfx2X1jbWfTfr6fYktnxwS
         dH4oTtTC6Ftv6Xrqyupz4TbWavJ4Hnci9IgQy3OXm07ogQLUBLltC0QaviWR+DDCb4Fl
         S21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208055; x=1796812855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=FcdRvFjDlemn77JNFRrgRNZ+hbvRTna7z1OEwDO5RDK4hGsqZ69JgOEriojm0Pfe3W
         Dj4qw8VpiT5hXTRZm2aobu/qg/6Y3Mj9F7xYEQgfaboqkDn72wtu/pupZCPGWSeWP36r
         LLUwgaYBTFqx9kwXfiND8wWrszjSIbU+6Ypm0kJqxsZvqe6RLsKaasMSompDwSjpG4jI
         a3PMdawAHPVfiy0ond5TaYuaoifvhBJH/C+DwWycqrhq+bvj/o5TASMhAeQfJIZ0jZ+M
         +AlykCabVA/A9O2YPfZNnBcBzdcaB8nPl3jNvut8jbgEoPTh2dejUSdFJ1MXvMQXJg7y
         qpFA==
X-Forwarded-Encrypted: i=1; AL+hErGfi9qTe5vAJUuo/gD2eMOlNQyTgWdFGQGzkQi7Ym36uDX/uegK73rYVaVYJA3HRfcHkRdLoPJU81k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C07HH6F6vVy8qkOVDGd6eVzfaaQFcCTWXv3EyOy/lN/RxEevK
	649OB0rsrI2fG3YgcuQzNBa5Q3fGyiwG4Antn8/2h+TSfLYx5olPQHErcI9RN0G2Sg==
X-Gm-Gg: AZFdTZdjREYizpfN+lXJ8oJGz7bHnRJd0E6EcfpFXWMngG6e07KDT9Vh6xk55ANvOKf
	7ecH71BPPUQPB1o7iNiGKs31iOw7wkSGN4gBHC6/gc8l1Ats4k5/3gYjSDRuLYJKC9YNVExvT8w
	rQRzZJm/2HSnZ/F+Y9BEKWXvg75PJrUUz8/dzAQ13tMWbfQc+ycoIpAJEFlQ9cRKG7n1kwHTasA
	ufgmUevlLjZ58BcdNShqmg/nH5WFIAUUkxKmDYHLtyD15OFSt1gCtUsvvTYNx+ZoWJBXFEyN241
	rym08sEYASms2NkFE2B6UxqkNdm8MjdLTdeZCk+TWAVHSuUDpCiqMQhTiHoGWg1lGN0Tqb5juve
	juoaHtif97Qh3gSMRiCxf0M6Xs+5ZCIcbALR9mML4tNhCqXAgNqW7Zhyt+GNlqGh0VTq+f+pjUe
	7jeRMRJJHZXyUVepXWkt/AXkCUe/qMxkKB2/jdGxVXgheD5jWBSEYjpBnJN38sntAptAvmV8FNO
	WtkRiQIvmUT71yNG8yw/MygtpzPByDUrsxWfUf7nb9EROCMP1y8jHL1Da1ae6Be4qMkb1iMp8ex
	N7pW1HGA99XIhb8vAyLPSGey0HNml6lvDKAz6okpTUE5a+10OCcKDYmlD5S2mE+JKsUh07P5MFV
	43a0ZIButtvspzxjJTA==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr55952547eec.5.1796208054778;
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm78720800eec.0.2026.12.02.02.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Wed,  2 Dec 2026 17:40:49 +0700
Message-ID: <20261202104049.3885787-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info> <20261201115842.3173386-1-jjc@jclark.com> <2026120147-snuff-praying-afca@gregkh> <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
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

On Wed, Dec 02, 2026 at 11:10:30AM +0100, Thorsten Leemhuis wrote:
> James, given that we get closer to -rc6 and you seem to known how to
> submit patches, could you be so kind to submit such a revert?

Done.

https://lore.kernel.org/all/20261202103853.3885406-1-jjc@jclark.com/

James

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159255;
	b=kTg54Ux1AdyfR8fBSf2n8Lg1s4bZTtWDfoxXTWU03VNi1iqJOxuReMa5YwbA8r/0Bmdi
	 6QaMqvWD7484K3bf+4c4XgGmTOXHl+XXwJjHH51bTtNNkbuz1+A7H0HUpXB4nFBOC3Ril
	 5WLs93vyQckhkewqY+peVw+PWsV0ifchTxQMEcTQC/GS7mToH3+afpwKgFw03HmxNhqIU
	 goj3cdx00XADzTClaQeSMG9Kfmhg5ja3WzBvxDxfRfMSS4L6i1X40EooJsM3Hbdh/P5oo
	 kcGreDvj87TPUM4Xue/jR66lU4Bkxx423BojDVv3WUD/axd0B5fiAI9BZUq2aqT6zoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WAV28BIyLMzJvILcONg9JpHmf3sbOLoastY6W1d5W2Y=;
	b=OgN54t8+VoHW2aZprwuubn9KyrQg/+qHSJwOlPwMTWkebYAFvPkT/Xh+Vd4JFsHxtQCN
	 zH+LkWeVo03SQvUJRUjQ806fte+ouDXRmv/5p/sFDN+s2WlTjtQLZLr+FFsO93iCOS06x
	 zmURUfw5IXc2Y+HMLAZEzKd8gygBR4LNoVBjEJl45KO6895Fib2eCEDfAGzhNHACPl9Is
	 348NOg3Ic0gwtj73Fonh/p5As2rBGsUDpvGYEqmdejFcao/qK1xRRgaBvOT5YEowmNieO
	 kj0h72X/sVAVhuKQhvfgOHoIqx1YWks0dBLDDa094jsOFSwB1aoLYUbXadoM1B3L8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlDeTVrH;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EA6606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlDeTVrH
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so6051473eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159254; x=1797764054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WAV28BIyLMzJvILcONg9JpHmf3sbOLoastY6W1d5W2Y=;
        b=XlDeTVrHGAwHMeHC45hUcuYQojDv/6DPcOASLfXW5dlMkOJ3MndFn1aOuXIp9DeCGZ
         fWdMT86diNX95SSj7pAUHy0Svp63POaFfEeqlJMnSFJHs+DyjWgV71yGHi0C65FFYrgV
         YKsX88MqTiyf39nmgYqlJ/r1o0iXVozJ4vuucl8CnT1qb2kka/sloz2nxiW/zEbTOyiG
         dlT8kKmyHyY0m42p+giJM0dJymOAGmpgXWoTUyPJc0D0hk8KfD/y+3v2+4Gw7QLmyufB
         mmb6nSPvFokAxrsL/hSKHEsgloZQhmpR59xVmBAjredkOb9lXpiJVUUpX84tz4Qfc+dO
         lhog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159254; x=1797764054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WAV28BIyLMzJvILcONg9JpHmf3sbOLoastY6W1d5W2Y=;
        b=TYiaWePpt0eAy5sMQlCfWT57aM7KXi9xBjul+RmcXauHpRbg1mU1ePwcK8KpYn8dxF
         MnjxBAt7Wb7tZYA+noOEN2lIOTxTnYSyD6x0jDsHqgilC4xXg3u+Ge3YuevuLwJkSl0K
         aKdPCJ8SggdaiN208MAsoflm/2GvUOGs65KajqLQvkYU0AHiN1ysUWoz6fNEO8EIzC+v
         v/csAezx2RXC0iPqlObaLP+cbl2G0nrFuTrc7+bXWJ+iaaKAktUa7L+lmPs2Z+SCK69q
         gCIAM8sXMLkQbrjAaRs4oCbNYlFNwC7XaxI3tcOf3mJTgEi6xR5Ens4Av2e6iJTYp3Ad
         4Hhw==
X-Gm-Message-State: APuU4Z88quwGdBAZDSxgUOSZfuT4+KDtbHnIYukEFzd2TzJuKxRXrUI4
	bfM8vZmxmlj9vWRaCdgggdawN3+rA+O467CzMhkGXCyNb2GOvcv8rcAv
X-Gm-Gg: AZFdTZdo2SUxZ3KQM3k7pYBHfLiWHKr/qh4dwjud8KvaZnCEj9tOMZ9DGxyNMLPoRnj
	5mGWMA3bf7dUMXMwA5uAiqcB4FCl8RwAyWelxr7s2CS5Qwn28cqdR7O8+sjiZAxLOR85DmxAf4E
	q4NjqGRoLD7ACcjVYJAUWxyFjEf9bJ5DNAKxlOZDOtrq0+5jzh/dqVWFtRGlnDRvSlnb91n2Ayc
	D4o5Gr8+6MSxbF2ynNdSKmRxVHr75YVXQ1i8BkZMkB8Lx4VYO7AdKQOT8PgJ/4HjCzdnDrU14sK
	HvEjnHsgHu5NicJkjCkYEKjuMa9lYefWNxzKI9TmvhaO5gmp+MGaF+CLtY8vuplDEfq/yV5LrJp
	Umj+dYFdo8wn+E1o1hxJKp5+mB9yOWZcVf8LWiRgouhbZzT6WJqKC2jTF0UvS6kvUWfrnFeeBjH
	f+NFiLQwepYbmyZPEvqtBjl/FcYFQhx+66ffIFjAzbwoHmPun1BknReAMIMY8qANHij6pSn9rO8
	HgD1nfE96v7wFAeKrpqMkqUSTqYba/CGXoPBjg/2+fohsev96bM6ktDmfSeZV1JPDuLCF4biNSv
	F6ygOb8X31mIfdV+YF2yREHmFreZsBG3qO30DYIDrmBsuIfybxzKkOyABf53/Q==
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr3533735eec.18.1797159254474;
        Sun, 13 Dec 2026 02:54:14 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm29833872eec.14.2026.12.13.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 0/2] usb: gadget: uvc: look up linked string ids at bind time
Date: Sun, 13 Dec 2026 10:53:51 +0000
Message-ID: <20261213105353.239790-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The UVC function and its extension units can be linked to strings in
strings/<langid>/ to replace the default string descriptors. The links
store the id the string has at link time, but configfs renumbers the
strings of a language when one is removed, so at bind time the stored
id can refer to another string, or past the end of cdev->usb_strings.

Store pointers to the linked strings instead and read their ids at
bind time. Patch 1 fixes the extension units, patch 2 the IAD and
streaming interface strings; they were added by different commits.

Vineet Thakran (2):
  usb: gadget: uvc: look up the string id of an extension unit at bind
    time
  usb: gadget: uvc: look up the string ids of the function at bind time

 drivers/usb/gadget/function/f_uvc.c        | 15 ++++++++-------
 drivers/usb/gadget/function/u_uvc.h        | 10 +++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 16 ++++++++--------
 drivers/usb/gadget/function/uvc_configfs.h |  2 +-
 4 files changed, 22 insertions(+), 21 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0


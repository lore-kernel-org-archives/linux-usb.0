Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434614;
	b=FKdcrGKL4Yof+Sq8aixLyqIcMyOMH5jDTks77wkd9aynLTWZzNFzFbtTvykEhrLRrqmr
	 LBKwo7kJ2/MluGZwwB6gbUEnpjBgwcdf0pu3Unf0QbzNNFET9e+/yfrRH5Kcmao0HzJlk
	 paUfHgT+tmJoGbCjXRN74nwY5sQdBZv18qMjWyQEjx1+5gImq6qUQiR8jLtw/cykno+hH
	 OWMftpXY2m18HCP0m/pimiY0tpi82CSpui/2Ek6fcuodhkt+WYvh3jz8g6rrxkWMQMk39
	 VuLxptc2pPi+D4Ku1kmX3xmYITDDG5AkywhmgVy+/pedWCLPxM1Pga3xuzRws2VqIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3k764vCNTIEhtyztzjw3ZGDT7OZ5Cb0cCAKTs7fgzYs=;
	b=KnylH4YH3e80YODzHD6+5uIQtMI2OBFGBRbhxkpnpcd/S04v+iD0BAdaWTioalquzSvw
	 SK5adPWtDh/e+122m5lz4OHwWK3eEXYdDOtRs9RUoPDf+qHgcKj2nS5vQHeZ17XBqi61j
	 AQ6eKsSeM3GRNZLUlgOE2o4QUklZyzlSd7ejwkLMH/WWIpdIMYxX5/Mxdlywzls54di2K
	 IhMvyVrM+qUJPTwsoShJiRX4T7aSWYJxKil0e8aKxrqyc/z8nCglP63ekNMDIChOEsyWr
	 irAXGYnf6gy+wpypbjy5GNjwhEWiOrkCFgNgRkdAlRDp9DbGTjR72tZ1e1wxbyBwmwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="va/k4AOx";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A41C606A32D
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 01:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A41C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=va/k4AOx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0464dd6b6so10836895ad.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 17:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434613; x=1797039413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3k764vCNTIEhtyztzjw3ZGDT7OZ5Cb0cCAKTs7fgzYs=;
        b=va/k4AOx87HQZduxBVPGhza8X09xqS4ru6EO0W7BSx44BqtzQJ5WHYtYtLrDkj/VWz
         u/d1qsWR6TD4PMYOfkxhnYgt/jO/1D4Dtg16Iy5QgX4N1m3HvMgIlJHVtZ/6vFkpBInW
         LOLdektA0HASnG19Y6Q8Vh5PN5v91qEkFyLa9Hkr9sGC2k4wk7AljF0HwRwViIuesRsi
         SwNbfMFdk43NhYBhio6RbNHkGBYgopg0tvTXx8Glc9A2xwwxl9lUZiexBek5YerCFRgV
         FXAef/HFHO89F1513qvSanWrlhKVeyqDVBHEkwDLOiiZBO8ynhFQJSuB0sUXB53kGrV8
         rjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434613; x=1797039413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3k764vCNTIEhtyztzjw3ZGDT7OZ5Cb0cCAKTs7fgzYs=;
        b=elAeLp+PZ1iCjaGLPRBPdJ6dM2mVtVjLMRCpijMTpLA/zAlKmQiult0uZoMQsQOZeW
         K2fIMKubCPff8wvt+iUfrzDnsQMSEVcXoLNpWVLImN2v+a3SaGTf6cG2w2glzwXlWQT6
         IeJZu4idfYr0lyHUzuAsSdUYwkbFXly56M6ALdt8a18mgvqxBn9nYYQhOJul7EfX/8Ye
         IJb+MIGpEwWABZGsXaxtctrPCn/hBaRb5H303r6XA7csgwYAwnZ1F0OwIhoNZ/FZJpbe
         zDfJ3FNrV0jZUdl+dDsZxGZOkFqLexvMJGO/wHi8hVbx5lYmOURCeBc61XQNywPeoKhM
         Gs+w==
X-Forwarded-Encrypted: i=1; AL+hErGa0+urA4pxYh97SAWMrTvv9pggu2Al7wwegih8HVLdJN7y4ztDdTcisswnw3VZ8+n0EX/AOurkx3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtnGPwPXKREuD7Hmn+QEVbl1/cfGQMKtT7V9lHY4Ww+AwfUDXS
	1lkgSHrbh67ktdWdAcnXMl3useBVNxoh3TNJsauSq5V8TdWayoYT3WSw
X-Gm-Gg: AZFdTZfC9NHCIMTgnV/oJhtlIcbydmHI+9TSA3JTiwps2KMsPfK75LWaKIpauOfR7Dr
	+KDR/Blv+tbG/DdW4G3cUq1CtGG9GwdpJQehHLWydsIaKn792GY42LxC2vUIX3nnQVWknDPDO23
	To2jhGp5WYR/MWzPddv0vudSiaYfLGncya9XvR/6+R07ovUF+PwYhp+NS9XQGpPn8fOJnRg6FJf
	sSJp+53OCPEZjoKx7CmFzwc0oUVJzQtHqUTYtsmQPZTE13tsb7BCjtsaA3mhP6rwChgSvUAwf85
	H7U89PG+u0sqiZc9X0MXUX4aIP48k1F+YQ42es6QBG2BG8LwVC28YXeKlpyMxJr+CYWWQUO+WS+
	oEtIyvJPbz1WjTJngK3Mhi81K/rlZ5U8aY8JZmKB5MbcXWiXNaEsvUNc7sbms3rWODHEAy9PgKh
	oiw9pt7rE30C7ncHhbjcvH7b5LGIQhqul4/4W1h9HyrKoVmU2WXXSMcvCRpQocU9C4iNlcJ3zmM
	Ebh444Sc3Ps9o4sYKUfwgm604NYuzsv71wYCmuy66HfLn2rhmzl4Z1NUxFtnHSHziGskYF7XUdo
	L0J9X6q7tn0H4yy29yE/45evfcok/XD10dOHTUAgOKkxNCW6ufyZhesAraDqV0206gDGdR+JzPU
	2cxVCxyICyVAnW4t1zVXi26okS7Rl7AxQhf4Nhmg1ric+3t1ez0QN4AC5
X-Received: by 2002:a17:903:2f83:b0:2f1:2d37:6e93 with SMTP id d9443c01a7336-2f1ba1bf696mr37967065ad.45.1796434612762;
        Fri, 04 Dec 2026 17:36:52 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ccd3sm20347595ad.36.2026.12.04.17.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:36:52 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	platform-driver-x86@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector numbers from refresh
Date: Sat,  5 Dec 2026 09:29:21 +0900
Message-ID: <20261205002923.1370-2-getfeus@gmail.com>
X-Mailer: git-send-email 2.49.1.windows.1
In-Reply-To: <20261205002923.1370-1-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

VGhlIEVDIFVDU0lfUkVHX1JFQUQgKDB4ZDMpIHJlc3BvbnNlIGNvbnRhaW5zIGEgcG9ydCBjb3Vu
dCwgYW4gdXBkYXRlCm1hc2sgYW5kIHBlci1wb3J0IHN0YXRlLiBnYW9rdW5fdWNzaV9yZWZyZXNo
KCkgcmV0dXJucyB0aGUgc2FtZSBzZW50aW5lbApmb3IgYSBmYWlsZWQgcmVhZCBhbmQgZm9yIGEg
c3VjY2Vzc2Z1bCByZWFkIHdpdGggYW4gZW1wdHkgbWFzay4gVGhlCmNhbGxlciBzZW5kcyBhbiBl
bXB0eSBQQU4gYWNrbm93bGVkZ21lbnQgaW4gYm90aCBjYXNlcy4KClJldHVybiBhIG9uZS1iYXNl
ZCBjb25uZWN0b3IgbnVtYmVyIGZvciBhIHZhbGlkIHVwZGF0ZS4gVGhpcyBsZWF2ZXMKemVybyBm
b3IgYW4gZW1wdHkgbWFzayBhbmQgbmVnYXRpdmUgdmFsdWVzIGZvciBlcnJvcnMuIFByb3BhZ2F0
ZSBhCm5lZ2F0aXZlIHJlYWQgZXJyb3IsIG1hcCBhIHBvc2l0aXZlIEVDIHN0YXR1cyB0byAtRUlP
LCBhbmQgcmV0dXJuCi1FTk9EQVRBIHdoZW4gdGhlIHVwZGF0ZSBuYW1lcyBhIHBvcnQgb3V0c2lk
ZSB0aGUgcmVwb3J0ZWQgcmFuZ2UuCk9ubHkgYWNrbm93bGVkZ2UgYW4gZW1wdHkgdXBkYXRlIHdo
ZW4gdGhlIHJlYWQgYWN0dWFsbHkgcmV0dXJuZWQgb25lLgoKRml4ZXM6IDAwMzI3ZDdmMmM4YyAo
InVzYjogdHlwZWM6IHVjc2k6IGFkZCBIdWF3ZWkgTWF0ZWJvb2sgRSBHbyB1Y3NpIGRyaXZlciIp
CkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IExlZSBZb3VuZ2pvb24g
PGdldGZldXNAZ21haWwuY29tPgotLS0KIGRyaXZlcnMvdXNiL3R5cGVjL3Vjc2kvdWNzaV9odWF3
ZWlfZ2Fva3VuLmMgfCAyNSArKysrKysrKysrKystLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAx
NCBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3Vz
Yi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jIGIvZHJpdmVycy91c2IvdHlwZWMvdWNz
aS91Y3NpX2h1YXdlaV9nYW9rdW4uYwppbmRleCA1NmY4YmJhYjkuLjhiMzIyZWM0YSAxMDA2NDQK
LS0tIGEvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYworKysgYi9k
cml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jCkBAIC0yNzMsNiArMjcz
LDcgQEAgc3RhdGljIHZvaWQgZ2Fva3VuX3Vjc2lfcG9ydF91cGRhdGUoc3RydWN0IGdhb2t1bl91
Y3NpX3BvcnQgKnBvcnQsCiAJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmcG9ydC0+bG9jaywgZmxh
Z3MpOwogfQogCisvKiBSZXR1cm4gYSBvbmUtYmFzZWQgY29ubmVjdG9yIG51bWJlciwgemVybyBm
b3IgYW4gZW1wdHkgbWFzaywgb3IgYW4gZXJybm8uICovCiBzdGF0aWMgaW50IGdhb2t1bl91Y3Np
X3JlZnJlc2goc3RydWN0IGdhb2t1bl91Y3NpICp1ZWMpCiB7CiAJc3RydWN0IGdhb2t1bl91Y3Np
X3JlZyB1cmVnOwpAQCAtMjgwLDE2ICsyODEsMTggQEAgc3RhdGljIGludCBnYW9rdW5fdWNzaV9y
ZWZyZXNoKHN0cnVjdCBnYW9rdW5fdWNzaSAqdWVjKQogCiAJcmV0ID0gZ2Fva3VuX2VjX3Vjc2lf
Z2V0X3JlZyh1ZWMtPmVjLCAmdXJlZyk7CiAJaWYgKHJldCkKLQkJcmV0dXJuIEdBT0tVTl9VQ1NJ
X05PX1BPUlRfVVBEQVRFOworCQlyZXR1cm4gcmV0IDwgMCA/IHJldCA6IC1FSU87CiAKIAl1ZWMt
Pm51bV9wb3J0cyA9IHVyZWcubnVtX3BvcnRzOwotCWlkeCA9IEdFVF9JRFgodXJlZy5wb3J0X3Vw
ZHQpOworCWlmICghdXJlZy5wb3J0X3VwZHQpCisJCXJldHVybiAwOwogCi0JaWYgKGlkeCA8IDAg
fHwgaWR4ID49IHVyZWcubnVtX3BvcnRzKQotCQlyZXR1cm4gR0FPS1VOX1VDU0lfTk9fUE9SVF9V
UERBVEU7CisJaWR4ID0gR0VUX0lEWCh1cmVnLnBvcnRfdXBkdCk7CisJaWYgKGlkeCA+PSB1cmVn
Lm51bV9wb3J0cykKKwkJcmV0dXJuIC1FTk9EQVRBOwogCiAJZ2Fva3VuX3Vjc2lfcG9ydF91cGRh
dGUoJnVlYy0+cG9ydHNbaWR4XSwgdXJlZy5wb3J0X2RhdGEpOwotCXJldHVybiBpZHg7CisJcmV0
dXJuIGlkeCArIDE7CiB9CiAKIHN0YXRpYyB2b2lkIGdhb2t1bl91Y3NpX2hhbmRsZV91c2JfbW9k
ZShzdHJ1Y3QgZ2Fva3VuX3Vjc2lfcG9ydCAqcG9ydCkKQEAgLTMyNiwxOCArMzI5LDE4IEBAIHN0
YXRpYyB2b2lkIGdhb2t1bl91Y3NpX2hhbmRsZV91c2JfbW9kZShzdHJ1Y3QgZ2Fva3VuX3Vjc2lf
cG9ydCAqcG9ydCkKIAogc3RhdGljIHZvaWQgZ2Fva3VuX3Vjc2lfdXNiX25vdGlmeV9pbmQoc3Ry
dWN0IGdhb2t1bl91Y3NpICp1ZWMpCiB7Ci0JaW50IGlkeDsKKwlpbnQgbnVtOwogCiAJaWYgKCF1
ZWMtPnVjc2ktPmNvbm5lY3RvcikgeyAvKiBzbG93IHRvIHJlZ2lzdGVyICovCiAJCWRldl9lcnJf
cmF0ZWxpbWl0ZWQodWVjLT5kZXYsICJ1Y3NpIGNvbm5lY3RvciBpcyBub3QgaW5pdGlhbGl6ZWQg
eWV0XG4iKTsKIAkJcmV0dXJuOwogCX0KIAotCWlkeCA9IGdhb2t1bl91Y3NpX3JlZnJlc2godWVj
KTsKLQlpZiAoaWR4ID09IEdBT0tVTl9VQ1NJX05PX1BPUlRfVVBEQVRFKQotCQlnYW9rdW5fZWNf
dWNzaV9wYW5fYWNrKHVlYy0+ZWMsIGlkeCk7IC8qIGFjayBkaXJlY3RseSBpZiBubyB1cGRhdGUg
Ki8KLQllbHNlCi0JCWdhb2t1bl91Y3NpX2hhbmRsZV91c2JfbW9kZSgmdWVjLT5wb3J0c1tpZHhd
KTsKKwludW0gPSBnYW9rdW5fdWNzaV9yZWZyZXNoKHVlYyk7CisJaWYgKCFudW0pCisJCWdhb2t1
bl9lY191Y3NpX3Bhbl9hY2sodWVjLT5lYywgR0FPS1VOX1VDU0lfTk9fUE9SVF9VUERBVEUpOwor
CWVsc2UgaWYgKG51bSA+IDApCisJCWdhb2t1bl91Y3NpX2hhbmRsZV91c2JfbW9kZSgmdWVjLT5w
b3J0c1tudW0gLSAxXSk7CiB9CiAKIC8qCi0tIAoyLjUzLjAKCg==

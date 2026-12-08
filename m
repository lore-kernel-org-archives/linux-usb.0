Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.16.66.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694048;
	b=3SArDNbqcrRUfQsNEiTcx/JixZBYx5ueRRIpA5jIp2lhOt8Mxqy9fDVcLXCIarYxLBEt
	 fRTGFOtUsA3dBIG1ONOwWDYWX2DaDRbFTyvoRSispkDdpp4l9VPqqyDUHgO2UYrS6x495
	 Uw/W2FVhcluPOWVR4Z+K5LKKdDPSksdzuAc9EiNjYUrJam88uvdhsOB7uY68D7lHX6OJI
	 hZAPvGWXZ+B5G3i1S8pU1iV8JLdLk0wIIxoixYxEuYfBTPJZPgyZY0lhiKmNKrDyxoMNO
	 SY7RA5mVL2uHa0lmctVrnIESEqn8WPZ2AjgTMLEwb2ac89y3hkNAmqgqTyT2SIcYteA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694048;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
	b=b28sKLrgFcTXzrYNksQO4aeKrDfcF/DUXBUGcxvs4Jlv4i6lhegqrWk6lbezJrQ6oAej
	 HMpzObN0/3XautahsGR78P5Hyj5qz4qyEpnqHEtu6ohZ/r/MGoEhyaGTMMAF0o8txpOg1
	 4vjryozAb706i2Be9MMx84NFXtds54AskCD9s9WwSFXnryvq1iG5fdENN9PmB5ZQi5jWr
	 JEeuX8oaj7oC1ARr7rmoTM8dlRBCFjJQEooQ94BTWHBPmoL66EfwJqxQJgd9nWbNFxWG8
	 OHxX4CuJmbHdKvO/l6hG7RD/qGMHgE5berOoY12vQrUL7Ltbgmev61UuCl+UV9YlNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=knowledgelink-corp.jp;
	spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=YKsiCxBe;
	arc=none smtp.remote-ip=160.16.66.31
Received: from blh4s.4307087.manager.combzmail.jp (blh4s.4307087.manager.combzmail.jp [160.16.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D964606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 01:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D964606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=knowledgelink-corp.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=YKsiCxBe
Received: by blh4s.4307087.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jk1rT0fjrz1N; Tue,  8 Dec 2026 01:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796693140; x=1796721940;
 bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
 b=YKsiCxBepeqbqn/vrnbKuqOeux25chBCw1RSAOAryuUkRriOobdDzJZohCPyjiKRSllX+hTAX
 EXaDXs/EzQaVJnUmIwW6ARsHRevOOFUih1nrKTNC5RtTPmh7YeFpYL78KaZUpMW+rhyhG9sUwjv
 A2kqxw1EMLvoVPVQeVMj7gAO1zHQmswEV0o3/Yrzk8/NBtINpcsKgquZOViWV/yKq9uA0I2igqa
 KCtvBSsNHiXUiuLyKcYe7NrNVdQjtl7RlU719PNBkwPFm/iMvQN5KNuF2acTeMpHteW2jWGC9sH
 0rOcS9pVhAqgXxF7XkeSwLqipR4V/4S7NAQfDo4itQqg==
Content-Transfer-Encoding: base64
X-Listid: Publication-5e79a59f32704dff94d6dca80d28ccdd
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 53bude27dn437eaa70628e1b0ea2c39c7f0x26c4f92cb310ib44efbbl-9c32070b281c
From: =?UTF-8?B?56We55Sw772c5LiA6Iis56S+5Zuj5rOV5Lq644OK?=
 =?UTF-8?B?44Os44OD44K444Oq44Oz44Kv?= <info@knowledgelink-corp.jp>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?B?56S+6ZW344Gu5Lya56S+44Gu44CM44Ko44O844K5?=
 =?UTF-8?B?44CN44CB44GE44Gk6L6e44KB44G+44GZ44GL77yf?=
 =?UTF-8?B?44CQ57WM5Za26ICF6ZmQ5a6a44K744Of44OK44O8?= =?UTF-8?B?44CR?=
Message-ID: <1moYWqppUleg1MD3BXeZbB-1796693018092@knowledgelink-corp.jp>
Date: Tue, 08 Dec 2026 01:23:37 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOODq+ODvOODq+OCkuaxuuOCgeOBn+OCieOAgeekvuWToeOBr+i+nuOCgeOCi+OBqeOB
k+OCjeOBiwrjgIDjgIzov7fjgo/jgarjgY/jgI3jgarjgaPjgZ/jgIIK44CACuOAgOOBk+OCjOOB
vuOBp+OBqzQsODAw56S+5Lul5LiK44G444Gu5pSv5o+044GL44KJ5YiG44GL44Gj44GfCuOAgArj
gIDigJzlh6HkurrigJ3jgpLluLjli53pm4blm6PjgavlpInjgYjjgosK44CA44Or44O844Or44Gu
44Gk44GP44KK5pa544KSCuOAgArjgIDmrKHjga7mnJ3npLzjgYvjgonlrp/ot7XjgafjgY3jgovl
vaLjgacK44CA5YiG44GL44KK44KE44GZ44GP5LiB5a+n44Gr44GK5Lyd44GI44GX44G+44GZ44CC
CgrilI/igKYgT3ZlcnZpZXcg4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4pSTCuOAgArjgIDjgIzjgYLjgYTjgaTjgYzovp7jgoHjgZ/jgonjgIHjgYbjgaHj
ga/lm57jgovjga7jgYvvvJ/jgI0K44CACuOAgOOAgOOCqOODvOOCueOBq+mgvOOCieOBmuKAnOWH
oeS6uuKAneOCkgrjgIDjgIDluLjli53pm4blm6PjgavlpInjgYjjgovjg6vjg7zjg6vjga7jgaTj
gY/jgormlrkKCuOAgOOAgOOAgOOAgOOAgOOAgOOAgOOAgOKAleKAleKAlQrjgIDjgIDml6XjgIDm
mYLjgIAxMuaciDnml6XvvIjmsLTvvIkxMzowMC0xNTowMArjgIDjgIDjgIDjgIDjgIDjgIAxMuac
iDIz5pel77yI5rC077yJMTM6MDAtMTU6MDAK44CA44CA44CA44CA44CA44CA4oC75YaF5a6544Gv
5ZCM44GY44Gn44GZ44CCCuOAgArjgIDjgIDkvJrjgIDloLTjgIBab29t54Sh5paZ6ZaL5YKs77yP
5a6a5ZOhMTAw5ZCNCuOAgOOAgOS6i+WLmeWxgOOAgOODiuODrOODg+OCuOODquODs+OCr+OCu+OD
n+ODiuODvOeqk+WPowrjgIAK44CA44CA6Kmz57Sw44Gv44GT44Gh44KJCuOAgOOAgGh0dHBzOi8v
a25vd2xlZGdlLWNvLmpwL3J1bGUvCgrilJfigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbi
gKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbilJsK44CACuOAgArjgIDlpJrj
gY/jga7npL7plbfjgajjgYroqbHjgZfjgZnjgovkuK3jgacK44CA44GT44Gu44KI44GG44Gq44GK
5oKp44G/44KS44KI44GP5Ly644GE44G+44GZ44CCCuOAgArjgIDjgIDjg7vjgqjjg7zjgrnjgYzo
vp7jgoHjgZ/jgonjgIHlo7LkuIrjgYzlpKfjgY3jgY/okL3jgaHjgosK44CA44CA44O75pyd56S8
44Gr6YGF44KM44Gm44GP44KL56S+5ZOh44GM44GE44Gm44KC44CB6Kqw44KC5L2V44KC6KiA44KP
44Gq44GECuOAgOOAgOODu+WQjOOBmOODn+OCueOBq+OAgeavjuWbnuiqrOaVmeOAguOBneOBruW+
jOOAgeiHquW3seWrjOaCquOBq+OBquOCiwoK44CA56CU5L+u44KC44CB44Kv44Os44OJ44KC44CB
6KmV5L6h5Yi25bqm44KC6Kmm44GX44Gf44CCCuOAgOOBneOCjOOBp+OCguaUueWWhOOBr+e2muOB
i+OBmuOAjOe1kOWxgOOBr+S6uuasoeesrOOBquOBruOBi+OAjeOBqOaEn+OBmOOBpuOBhOOCi+OA
ggrjgIAK44CACuOAgOOBneOCk+OBquOBiuaCqeOBv+OCkuino+axuuOBl+OAgeaIkOaenOOCkueU
n+OBv+WHuuOBmeS8muekvuOBq+S4gOWkieOBleOBm+OCiwrjgIDmnKzos6rjgpLjgaTjgYTjgZ/j
gIHjg6vjg7zjg6vjgaXjgY/jgorjgpLjgYrkvJ3jgYjjgZfjgb7jgZnjgIIKCuOAgArigJUg44K7
44Of44OK44O844Gn5b6X44KJ44KM44KL44GT44GoIOKAlQoK44CA44O744Or44O844Or44KS5aKX
44KE44GZ44Go56S+5ZOh44Gv6L6e44KB44KL44Gu44GL77yf44G444Gu562U44GICuOAgOODu+OA
jOWnv+WLouOBruODq+ODvOODq+OAjeOBruaxuuOCgeaWuQrjgIDjg7vjgIzlrozlhajntZDmnpzj
gI3jga7mjIfnpLrjgavmm7jjgY3mj5vjgYjjgovmlrnms5UK44CA44O744Ko44Op44O85pmC44Gr
5LiK5Y+444GM44GL44GR44KL44CM5LiA6KiA44CNCuOAgArjgIAK44CA44GE44Ga44KM44KC44CB
57+M5pel44Gu5pyd56S844GL44KJ6Kmm44GX44Gm44GE44Gf44Gg44GR44KL5YaF5a6544Gn44GZ
44CCCuOAgArjgIDoh6rnpL7jga7ntYTnuZTjgavluIzmnJvjgpLmjIHjgaTjgZ/jgoHjga7msJfj
gaXjgY3jgpLlvpfjgonjgozjgosK44CA5YaF5a6544Go44Gq44Gj44Gm44GK44KK44G+44GZ44Gu
44Gn44CB44Gc44Gy44GU6KaW6IG044GP44Gg44GV44GE44CC44CACuOAgArjgIAKXy9fL18vXy9f
L18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fLwoK44CA5LiA6Iis56S+5Zuj5rOV
5Lq644OK44Os44OD44K444Oq44Oz44KvCuOAgOadseS6rOmDveWNg+S7o+eUsOWMuuelnueUsOWw
j+W3neeUujEtOC0zCuOAgOOCu+ODn+ODiuODvOeqk+WPo++8mjAzLTUyNTYtNzYzOAoK4oCm4oCm
4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4oCm4oCmCuOAgOODoeODvOODq+ahiOWGheOBjOS4jeimgeOBquaWueOBq+OBr+OB
lOi/t+aDkeOCkuOBiuaOm+OBkeOBl+OBvuOBl+OBpgrjgIDlpKflpInnlLPjgZfoqLPjgZTjgZbj
gYTjgb7jgZvjgpPjgIIK44CA44GK5omL5pWw44Gn44GZ44GM5LiL6KiYVVJM44KI44KK5omL57aa
44GN44KS44GK6aGY44GE6Ie044GX44G+44GZ44CCCuOAgArjgIDphY3kv6Hjga7op6PpmaTkvp3p
oLzjga/jgZPjgaHjgokK44CAaHR0cHM6Ly9mYy1rbm93bGVkZ2VsaW5rLWNvcnAuanAvbWFpbC8K
Cl8vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy8K

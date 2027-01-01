//©///////////////////////////////////////////////////////////////////////////©//
//
//  Copyright 2021-2025 BIA-Technologies Limited Liability Company
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//
//©///////////////////////////////////////////////////////////////////////////©//

#Область СлужебныйПрограммныйИнтерфейс

Процедура ИсполняемыеСценарии() Экспорт
	
	ЮТТесты
		.ДобавитьТест("ФайлКомпоненты")
		.ДобавитьТест("ФайлКомпонентыНеподдерживаемоеОкружение")
			.СПараметрами("Linux", "ARM64")
			.СПараметрами("Linux", "")
			.СПараметрами("", "");
	
КонецПроцедуры

Процедура ФайлКомпоненты() Экспорт
	
	Описание = ЮТКомпоненты.ОписаниеКомпонентыСервисногоНазначения();
	Результат = ЮТКомпонентыСлужебныйВызовСервера.ФайлКомпоненты(Описание.ИмяМакета, "Linux", "x86_64");
	
	ЮТест.ОжидаетЧто(Результат)
		.Свойство("ИмяФайла").Равно("YaxUnitAddIn-x64.so")
		.Свойство("Данные").ИмеетТип("ДвоичныеДанные");
	
КонецПроцедуры

Процедура ФайлКомпонентыНеподдерживаемоеОкружение(ОперационнаяСистема, Архитектура) Экспорт
	
	Описание = ЮТКомпоненты.ОписаниеКомпонентыСервисногоНазначения();
	Результат = ЮТКомпонентыСлужебныйВызовСервера.ФайлКомпоненты(Описание.ИмяМакета, ОперационнаяСистема, Архитектура);
	
	ЮТест.ОжидаетЧто(Результат).ЭтоНеопределено();
	
КонецПроцедуры

#КонецОбласти
